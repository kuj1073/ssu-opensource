FROM ubuntu:20.04
RUN apt update && apt install -y python
RUN echo "print('hello docker')" > test.py
RUN chmod 775 test.py
CMD python test.py
