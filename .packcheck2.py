import json, subprocess, os
lock = json.load(open('/Users/admin/.config/nvim/nvim-pack-lock.json'))['plugins']
behind = []
for name, info in sorted(lock.items()):
    d = os.path.expanduser('~/.local/share/nvim/site/pack/core/opt/' + name)
    subprocess.run(['git','-C',d,'fetch','origin','--quiet'], capture_output=True)
    head = subprocess.run(['git','-C',d,'rev-parse','--abbrev-ref','origin/HEAD'], capture_output=True, text=True).stdout.strip().replace('origin/','')
    if not head: head = 'main'
    tip = subprocess.run(['git','-C',d,'rev-parse','origin/' + head], capture_output=True, text=True).stdout.strip()
    disk = subprocess.run(['git','-C',d,'rev-parse','HEAD'], capture_output=True, text=True).stdout.strip()
    if tip and tip != disk:
        n = subprocess.run(['git','-C',d,'rev-list','--count', disk + '..' + tip], capture_output=True, text=True).stdout.strip()
        behind.append(name + ': ' + n + ' new on ' + head)
if behind:
    print(chr(10).join(behind))
else:
    print('all plugins at latest upstream commit')
