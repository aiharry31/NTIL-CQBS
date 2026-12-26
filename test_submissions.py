"""Regression tests use temporary files and never add an entry to the archive."""
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_submissions as c


class Submissions(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.path = Path(tmp.name)
        self.data = b'5 4\n0 0\n1 2\n2 1\n4 3\n'
        self.meta = {k:'pending' for k in c.FIELDS}

    def add(self, name, data):
        (self.path / (name+'.txt')).write_bytes(data)
        (self.path / (name+'.json')).write_text(json.dumps(self.meta))

    def test_valid(self):
        self.add('sample',self.data)
        c.check(self.path)

    def test_invalid(self):
        for case, reason in [(b'5 3\n4 4\n0 0\n2 2\n','collinear'),
                             (b'5 3\n1 2\n1 1\n1 3\n','collinear'),
                             (b'5 2\n0 0\n5 1\n','bounds'),
                             (b'5 2\n0 0\n0 0\n','duplicate point'),
                             (b'5 3\n0 0\n2 1\n','count'),
                             (b'5 1\n1.5 1\n','integers')]:
            with self.subTest(case=case), self.assertRaisesRegex(ValueError,reason):
                self.add('sample',case)
                c.check(self.path)

    def test_all_symmetries(self):
        n,points = c.parse(self.data)
        self.add('a',self.data)
        for image in c.images(n,set(points)):
            self.add('b',c.atlas.text(n,sorted(image, reverse=True)))
            with self.assertRaisesRegex(ValueError,'D4 duplicate'):
                c.check(self.path)

    def test_credits(self):
        self.add('a',self.data)
        (self.path/'a.json').unlink()
        with self.assertRaisesRegex(ValueError,'a.json'):
            c.check(self.path)
        for value in ('','example'+'@'+'example.org'):
            self.meta['review'] = value
            self.add('a',self.data)
            with self.assertRaisesRegex(ValueError,'review'):
                c.check(self.path)

    def test_archive_reflection(self):
        n,v = c.parse((c.ROOT/'data/featured/S01.txt').read_bytes())
        self.add('mirror',c.atlas.text(n,[(n-1-x,y) for x,y in v]))
        with self.assertRaisesRegex(ValueError,'duplicates atlas'):
            c.check(self.path)

    def test_reconstructed_board(self):
        n,v = c.parse(next(c.atlas.selected(506)))
        with self.assertRaisesRegex(ValueError,'duplicates selected board'):
            c.archive_check({(n,len(v)):{c.canonical(n,v):'test'}})

    def test_190_addition_lookup(self):
        n, v = c.parse((c.ROOT/'atlas/100-190/17049.txt').read_bytes())
        with self.assertRaisesRegex(ValueError, 'duplicates atlas 100 190 index 17049'):
            c.archive_check({(n,len(v)):{c.canonical(n,v):'test'}})


if __name__ == '__main__':
    unittest.main()
