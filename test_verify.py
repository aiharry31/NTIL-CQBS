"""Regression tests for the public witness checker."""
import tempfile
import unittest
from pathlib import Path
from verify import validate, insert, read_board, read_rle, rotate


class CertificateTests(unittest.TestCase):
    def test_legal(self):
        self.assertEqual(validate(4,[(0,0),(1,3),(3,1),(2,1)]),6)

    def test_collinear_and_invalid(self):
        for points in ([(0,0),(1,3),(3,1),(2,2)],[(0,3),(2,1),(3,0)],[(0,0),(0,2),(0,3)],[(1,1),(1,1)],
                       [(0,0),(2,2),(3,3)],[(-1,2),(1,2)],[(1,4),(0,1)]):
            with self.subTest(points=points), self.assertRaises(ValueError):
                validate(4,points)

    def test_pair_needs_sequential_check(self):
        points = {(0,0),(1,0),(99,99),(98,99)}
        validate(100,points)
        with self.assertRaises(ValueError):
            insert(points,(2,0))
        s = {(0,1),(1,0)}
        insert(s,(0,0))
        with self.assertRaises(ValueError):
            insert(s,(0,2))

    def test_format(self):
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp)/'input'
            file.write_text('4 2\n0 1\n')
            with self.assertRaises(ValueError):
                read_board(file)
            file.write_text('x = 4, y = 4\no2$2bo!')
            self.assertEqual(read_rle(file),(4,{(0,0),(2,2)}))
            file.write_text('x = 4, y = 4\n5o!')
            with self.assertRaises(ValueError):
                read_rle(file)

    def test_rotation(self):
        self.assertEqual(rotate(100,{(0,32)}),{(67,0)})


if __name__=='__main__':
    unittest.main()
