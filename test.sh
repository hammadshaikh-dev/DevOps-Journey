echo "hammad is learning"
#!/bin/bash
echo "---monitoring my laptop---"
df -h | grep '^/dev/'
free -h | grep "Mem"
echo "---website status---"
curl -Isl https://www.chaajao.com | head -n 1
