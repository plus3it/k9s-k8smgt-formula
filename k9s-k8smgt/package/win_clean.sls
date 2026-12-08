# -*- coding: utf-8 -*-
# vim: ft=sls

# This kills the binaries (etc.) that came from directly "unrolling" the
# initially-downloade archive-file
Remove K9s Installation Directory:
  file.absent:
    - name: 'C:\\Program Files\\K9S'
