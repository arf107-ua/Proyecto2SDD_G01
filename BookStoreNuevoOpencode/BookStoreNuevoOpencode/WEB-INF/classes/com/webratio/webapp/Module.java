package com.webratio.webapp;

public class Module implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _moduleId;

    private java.lang.String _moduleName;

    private java.util.Set _defaultModuleToGroup = new java.util.HashSet();

    private java.util.Set _moduleToGroup = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getModuleId() {
        return _moduleId;
    }

    public void setModuleId(java.lang.String _moduleId) {
        this._moduleId = _moduleId;
    }

    public java.lang.String getModuleName() {
        return _moduleName;
    }

    public void setModuleName(java.lang.String _moduleName) {
        this._moduleName = _moduleName;
    }

    public java.util.Set getDefaultModuleToGroup() {
        return _defaultModuleToGroup;
    }

    public void setDefaultModuleToGroup(java.util.Set _defaultModuleToGroup) {
        this._defaultModuleToGroup = _defaultModuleToGroup;
    }

    public java.util.Set getModuleToGroup() {
        return _moduleToGroup;
    }

    public void setModuleToGroup(java.util.Set _moduleToGroup) {
        this._moduleToGroup = _moduleToGroup;
    }

    public float getSearchScore() {
        return _searchScore;
    }

    public void setSearchScore(float _searchScore) {
        this._searchScore = _searchScore;
    }

    public String toString() {
        java.lang.StringBuffer sb = new java.lang.StringBuffer();
        sb.append(super.toString());
        int n = sb.length() - 1;
        if (sb.charAt(n) == ']') {
            sb.setCharAt(n, ',');
        } else {
            sb.append('[');
        }
        if (_oid != null)
            sb.append("oid=" + _oid + ',');
        if (_moduleId != null)
            sb.append("moduleId=" + _moduleId + ',');
        if (_moduleName != null)
            sb.append("moduleName=" + _moduleName + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.Module)) {
            return false;
        }
        com.webratio.webapp.Module __other = (com.webratio.webapp.Module) obj;
        java.lang.Object key = null;
        java.lang.Object otherKey = null;
        key = this.getOid();
        otherKey = __other.getOid();
        if (key == null) {
            if (otherKey != null) {
                return false;
            }
        } else {
            if (otherKey == null) {
                return false;
            } else if (!key.equals(otherKey)) {
                return false;
            }
        }
        return true;
    }

    public int hashCode() {
        int hashCode = 0;
        java.lang.Object key = null;
        key = this.getOid();
        if (key != null) {
            hashCode |= key.hashCode();
        }
        return hashCode;
    }
}
