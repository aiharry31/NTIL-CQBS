"""Render the two featured witnesses in the same coordinate system. No packages needed."""
from pathlib import Path
from verify import read_board

ROOT = Path(__file__).resolve().parent


def render():
    out = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 594" width="1100" height="594" role="img" aria-labelledby="title desc">',
           '<title id="title">Two disjoint 192-point witnesses on the 100 by 100 grid</title>',
           '<desc id="desc">Each set has 48 quarter-turn orbits. Columns and rows start at zero at the top left. Grid lines are ten units apart.</desc>',
           '<rect width="1100" height="594" fill="#f7f9fa"/>',
           '<g font-family="system-ui, sans-serif" fill="#152e40">',
           '<path d="M550 30V562" stroke="#d4dde2"/>']
    for x0,tag,ink in [(55,'S01','#006e70'),(595,'S02','#af4721')]:
        n,sites = read_board(ROOT/'data'/'featured'/(tag+'.txt'))
        assert n==100 and len(sites)==192
        out += [f'<g transform="translate({x0} 70)">',
                f'<text y="-27" font-size="25" font-weight="700" fill="{ink}">{tag}</text>',
                '<text x="460" y="-27" text-anchor="end" font-size="17">192 points · 48 orbits</text>',
                '<rect x="-4" y="-4" width="468" height="468" fill="white" stroke="#b8c9d1"/>']
        for a in range(0,100,10):
            v=a*4.6
            out.append(f'<path d="M{v:.1f} 0v460M0 {v:.1f}h460" stroke="#d9e4e8" stroke-width="1"/>')
        for a in (0,20,40,60,80,99):
            v=a*4.6
            out.append(f'<text x="-12" y="{v+5:.1f}" text-anchor="end" font-size="14">{a}</text>')
            out.append(f'<text x="{v:.1f}" y="485" text-anchor="middle" font-size="14">{a}</text>')
        out.extend(f'<circle cx="{4.6*x:.1f}" cy="{4.6*y:.1f}" r="3.3" fill="{ink}"/>' for x,y in sorted(sites))
        out.append('</g>')
    return '\n'.join(out+['</g>','</svg>',''])


if __name__=='__main__':
    print(render(),end='')
