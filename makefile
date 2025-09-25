
admin:
	screen -S admin -d -m serve -s /home/liquidcat/proj/robocon_2026/sy_recruitment/frontend/admin-dashboard/build -l 25565

panel:
	screen -S panel -d -m serve -s /home/liquidcat/proj/robocon_2026/sy_recruitment/frontend/interview-dashboard/build -l 44327

onspot:
	screen -S onspot -d -m serve -s /home/liquidcat/proj/robocon_2026/sy_recruitment/frontend/onspot-form/build -l 42156

server:
	screen -S server -d -m gunicorn --chdir=/home/liquidcat/proj/robocon_2026/sy_recruitment/backend/ server:app -w 16 -b 0.0.0.0:34758
