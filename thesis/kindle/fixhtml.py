import re
import sys

html = sys.argv[1]

print 'Converting ' , html, '...'
d = open(html,'rt').read()
lines = d.split('\n')
nd = []
h = re.compile('height="(?P<pt>\d+\.{1}\d+)pt"',re.MULTILINE)
w = re.compile('width="(?P<pt>\d+\.{1}\d+)pt"',re.MULTILINE)
c = re.compile('',re.MULTILINE)
cb = re.compile('<\s*center\s*>',re.MULTILINE)
ce = re.compile('</\s*center\s*>',re.MULTILINE)
a = re.compile('',re.MULTILINE)

def rplw(m):
    pt = str(int(float(m.group('pt'))+1))
    return 'width="' + pt + 'pt"'

def rplh(m):
    pt = str(int(float(m.group('pt'))+1))
    return 'height="' + pt + 'pt"'

def rplc(m):
    return ''

def rplcb(m):
    return '<div class="center-eq">'

def rplce(m):
    return '</div>'

def rpla(m):
    return ''

d = re.sub(h,rplh,d)
d = re.sub(w,rplw,d)
d = re.sub(c,rplc,d)
d = re.sub(cb,rplcb,d)
d = re.sub(ce,rplce,d)
d = re.sub(a,rpla,d)

f = open(html,'wt')
f.write(d)
f.close()
    
        
