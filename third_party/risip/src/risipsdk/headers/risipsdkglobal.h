/***********************************************************************************
**    Copyright (C) 2016  Petref Saraci
**    http://risip.io
**
**    This program is free software: you can redistribute it and/or modify
**    it under the terms of the GNU General Public License as published by
**    the Free Software Foundation, either version 3 of the License, or
**    (at your option) any later version.
**
**    This program is distributed in the hope that it will be useful,
**    but WITHOUT ANY WARRANTY; without even the implied warranty of
**    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
**    GNU General Public License for more details.
**
**    You have received a copy of the GNU General Public License
**    along with this program. See LICENSE.GPLv3
**    A copy of the license can be found also here <http://www.gnu.org/licenses/>.
**
************************************************************************************/
#ifndef RISIPSDKGLOBAL_H
#define RISIPSDKGLOBAL_H

#include <QtCore/qglobal.h>
#include <QtCore/qmetatype.h>
#include <QtQml/qqmlregistration.h>

class QQmlEngine;
class QJSEngine;

// Forward declarations for all Risip types so Q_DECLARE_OPAQUE_POINTER
// can be applied centrally — prevents constexpr meta-object failures when
// a class is only forward-declared but used in a Q_PROPERTY or signal.
namespace risip {
class RisipAccount;
class RisipAccountConfiguration;
class RisipBuddy;
class RisipEndpoint;
class RisipMessage;
class RisipPhoneContact;
class RisipPhoneNumber;
class RisipPhoneNumbersModel;
}

Q_DECLARE_OPAQUE_POINTER(risip::RisipAccount*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipAccountConfiguration*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipBuddy*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipEndpoint*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipMessage*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipPhoneContact*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipPhoneNumber*)
Q_DECLARE_OPAQUE_POINTER(risip::RisipPhoneNumbersModel*)

namespace risip {

#if defined(RISIP_VOIPSDK_EXPORT)
#  define RISIP_VOIPSDK_EXPORT Q_DECL_EXPORT
#else
#  define RISIP_VOIPSDK_EXPORT Q_DECL_IMPORT
#endif

} //end of risip namespace

#endif // RISIPSDKGLOBAL_H
