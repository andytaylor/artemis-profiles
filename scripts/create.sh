echo sourcing $1/create.properties
source $1/create.properties
echo creating broker in brokers/$1 with $CREATE_ARGS
$ARTEMIS_HOME/bin/artemis create brokers/$1 $CREATE_ARGS

if test -f $1/broker.properties; then
  echo $1/broker.properties "File exists, copying."
  cp $1/broker.properties brokers/$1/etc/broker.properties
fi
