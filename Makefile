init:
	pyenv install -s 3.11.8
	virtualenv --python="${HOME}/.pyenv/versions/3.11.8/bin/python" "venv"
	./venv/bin/pip3 install -r requirements.txt
	(echo "run 'source venv/bin/activate' now")


apply-dev:
	octodns-sync --config-file=./examples/config/dev.yaml --doit
