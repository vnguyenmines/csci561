FROM debian:latest

RUN apt update -y && \
    apt install sbcl zsh wget -y && \
    wget https://beta.quicklisp.org/quicklisp.lisp && \
    sbcl --load quicklisp.lisp --eval '(quicklisp-quickstart:install)' --eval '(ql-util:without-prompting (ql:add-to-init-file))' --eval '(ql:quickload "quicklisp-slime-helper")' --eval '(quit)'

WORKDIR /opt

CMD ["sleep", "infinity"]
