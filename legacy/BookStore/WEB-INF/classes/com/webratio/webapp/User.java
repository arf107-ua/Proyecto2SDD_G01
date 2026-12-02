package com.webratio.webapp;

public class User implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _username;

    private java.lang.String _password;

    private java.lang.String _email;

    private java.lang.String _firstName;

    private java.lang.String _lastName;

    private java.lang.String _gender;

    private java.sql.Date _birthdate;

    private java.lang.String _shippingAddress;

    private java.util.Set _userToGroup = new java.util.HashSet();

    private com.webratio.webapp.Group _userToDefaultGroup;

    private java.util.Set _userToOrder = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getUsername() {
        return _username;
    }

    public void setUsername(java.lang.String _username) {
        this._username = _username;
    }

    public java.lang.String getPassword() {
        return _password;
    }

    public void setPassword(java.lang.String _password) {
        this._password = _password;
    }

    public java.lang.String getEmail() {
        return _email;
    }

    public void setEmail(java.lang.String _email) {
        this._email = _email;
    }

    public java.lang.String getFirstName() {
        return _firstName;
    }

    public void setFirstName(java.lang.String _firstName) {
        this._firstName = _firstName;
    }

    public java.lang.String getLastName() {
        return _lastName;
    }

    public void setLastName(java.lang.String _lastName) {
        this._lastName = _lastName;
    }

    public java.lang.String getGender() {
        return _gender;
    }

    public void setGender(java.lang.String _gender) {
        this._gender = _gender;
    }

    public java.sql.Date getBirthdate() {
        return _birthdate;
    }

    public void setBirthdate(java.sql.Date _birthdate) {
        this._birthdate = _birthdate;
    }

    public java.lang.String getShippingAddress() {
        return _shippingAddress;
    }

    public void setShippingAddress(java.lang.String _shippingAddress) {
        this._shippingAddress = _shippingAddress;
    }

    public java.util.Set getUserToGroup() {
        return _userToGroup;
    }

    public void setUserToGroup(java.util.Set _userToGroup) {
        this._userToGroup = _userToGroup;
    }

    public com.webratio.webapp.Group getUserToDefaultGroup() {
        return _userToDefaultGroup;
    }

    public void setUserToDefaultGroup(com.webratio.webapp.Group _userToDefaultGroup) {
        this._userToDefaultGroup = _userToDefaultGroup;
    }

    public java.util.Set getUserToOrder() {
        return _userToOrder;
    }

    public void setUserToOrder(java.util.Set _userToOrder) {
        this._userToOrder = _userToOrder;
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
        if (_username != null)
            sb.append("username=" + _username + ',');
        if (_password != null)
            sb.append("password=" + _password + ',');
        if (_email != null)
            sb.append("email=" + _email + ',');
        if (_firstName != null)
            sb.append("firstName=" + _firstName + ',');
        if (_lastName != null)
            sb.append("lastName=" + _lastName + ',');
        if (_gender != null)
            sb.append("gender=" + _gender + ',');
        if (_birthdate != null)
            sb.append("birthdate=" + _birthdate + ',');
        if (_shippingAddress != null)
            sb.append("shippingAddress=" + _shippingAddress + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.User)) {
            return false;
        }
        com.webratio.webapp.User __other = (com.webratio.webapp.User) obj;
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
