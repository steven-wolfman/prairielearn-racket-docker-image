FROM registry.access.redhat.com/ubi9/ubi:latest


# I THINK: I need main.py from the other autograder and that that accomplishes much of whot
# the PL documentation says needs to happen. So, I'll need whatever minimum is necessary to get that.
# I should probably ask what the current starting point for new autograders is on the PL slack!
#
# Then, I need to install Racket and go to town with my autograder.

# I would like to use a multi-stage build to do the build below and then switch to ubi-minimal or ubi-micro instead.
# But, for now, I'll just leave it like this.

# Needed for AWS to properly handle UTF-8
ENV PYTHONIOENCODING=UTF-8

ENV PATH=$PATH:/root/.local/bin:/home/ag/.local/bin

RUN yum -y update

# Install sudo command, Python, curses (for terminal display?)
# AWS utilities, make.
RUN yum install -y sudo && \
    yum install -y python3 python3-pip && \
    yum install -y ncurses-libs && \
    python3 -m pip install awscli requests && \
    yum install -y make

# Install EPEL repository for Racket packages
RUN yum install -y https://dl.fedoraproject.org/pub/epel/epel-release-latest-9.noarch.rpm

# Install Racket with comprehensive library collection (but no GUI tools like DrRacket)
RUN yum install -y racket racket-collects racket-pkgs

# Clean up.
RUN yum clean all && \
    rm -rf /var/cache/yum && \
    rm -rf /tmp/* && \
    rm -rf /var/tmp/*

# ag = autograder, just a username for the account to run grading.
RUN useradd ag

# This is the required folder in which PrairieGrade places files.
RUN mkdir /grade

ADD main.py /
    

