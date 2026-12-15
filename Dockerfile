FROM groovy:3.0.25-jdk25

COPY --chown=groovy:groovy k8s/* /home/groovy/
COPY --chown=groovy:groovy target/hsa-cache-*.jar /home/groovy/.groovy/lib/

RUN groovy grabit.groovy
