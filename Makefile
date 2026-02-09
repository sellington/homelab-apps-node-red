.PHONY: deploy stop status

deploy:
	nomad job run node-red.nomad

stop:
	nomad job stop -purge $(basename node-red.nomad .nomad)

status:
	nomad job status $(basename node-red.nomad .nomad)
