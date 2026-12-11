# pyke
A Build system made in Ruby when i was bored

## Requirements
spinel, cc or any other C compiler for spinel, git and make

## Building from source
to build pyke, execute these commands:
```bash
git clone https://github.com/bernardo1928/pyke.git
cd pyke
make
```
and to install to all users, run this
```bash
sudo make install
# or use doas
```

## How to create a task
Create your task in "task/" with no extension (for example, a task named Hello-world will be "task/Hello-world") by putting raw commands into it with your preferred editor
