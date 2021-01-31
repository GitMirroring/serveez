#! /bin/sh -e
# autogen.sh
#
# Copyright (C) 2021 Raimund Jacob-Bloedorn <raimi@lkcc.org>
# Copyright (C) 2011-2014, 2020, 2021 Thien-Thi Nguyen
# Copyright (C) 2001, 2002, 2003 Stefan Jahn <stefan@lkcc.org>
# Copyright (C) 1999 Martin Grabmueller <mgrabmue@cs.tu-berlin.de>
#
# This is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3, or (at your option)
# any later version.
#
# This software is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this package.  If not, see <http://www.gnu.org/licenses/>.

cd `dirname $0`

# Lazily clone guile-baux-tool
if [ ! -e guile-baux ]; then
    git clone https://www.gnuvola.org/software/guile-baux.git guile-baux
    (cd guile-baux && make)
fi

# Short overview of the versions
for tool in autoconf libtool automake makeinfo ./guile-baux/guile-baux-tool make ; do
    $tool --version | sed 's/^/using: /;1q'
done

# Make some Guile-BAUX functionality available.
./guile-baux/guile-baux-tool snuggle h src/gi-sup/
./guile-baux/guile-baux-tool snuggle m4 m4/
./guile-baux/guile-baux-tool import \
    c2x \
    as-C-byte-array \
    punify \
    c-tsar \
    tsar \
    tsin \
    gbaux-do

# Invoke all the auto* tools.
autoreconf --verbose --force --install --symlink --warnings=all

# We used to run configure here, but that's not really part of
# the bootstrap proper.  However, a nice reminder hurts no one.
echo 'You can run ./configure --enable-maint-mode now (use option --help for more info).'
