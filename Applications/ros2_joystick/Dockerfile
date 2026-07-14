FROM ros2:jazzy

COPY entrypoint.sh entrypoint.sh

RUN sudo chmod +x entrypoint.sh

ENTRYPOINT [ "/home/ubuntu/entrypoint.sh" ]
CMD [ "ros2", "launch", "joystick_driver", "joystick.launch.py" ]
