// Qt requires Q_IMPORT_QML_PLUGIN to be in a translation unit that does NOT
// include any headers with "using namespace pj;" (pjsip pollutes global ns).
#include <QtQml/qqmlextensionplugin.h>

// Imports the statically-linked Risip QML module plugin, ensuring all
// QML_ELEMENT / QML_SINGLETON types registered in risipsdk are visible.
Q_IMPORT_QML_PLUGIN(RisipPlugin)
