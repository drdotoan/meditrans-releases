import json, os, subprocess, sys, time
from PIL import ImageGrab
app = os.path.abspath("test-install")
os.makedirs("shots", exist_ok=True)
# 1. the window program draws the new page
popup = subprocess.Popen([os.path.join(app, "MediTransPopup.exe")], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
popup.stdin.write((open("spec.json", encoding="utf-8").read() + "\n").encode()); popup.stdin.flush()
time.sleep(12); ImageGrab.grab().save("shots/live.png"); popup.kill(); time.sleep(2)
# 2. the whole app starts (stops at the sign-in window: no account on this machine)
env = dict(os.environ, MEDIATRANS_DATA_DIR=os.path.abspath("data"))
os.makedirs("data", exist_ok=True)
exe = subprocess.Popen([os.path.join(app, "MediTransAI-Windows.exe")], env=env, cwd=app)
time.sleep(25); ImageGrab.grab().save("shots/app.png")
alive = exe.poll() is None
subprocess.run(["taskkill", "/T", "/F", "/PID", str(exe.pid)], check=False)
assert alive, "the app exited: %s" % exe.returncode
