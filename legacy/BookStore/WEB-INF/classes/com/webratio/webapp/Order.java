package com.webratio.webapp;

public class Order implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.Double _totalAmount;

    private com.webratio.webapp.Order_TotalAmountBean _totalAmountBean;

    private java.sql.Timestamp _date;

    private java.lang.Boolean _status;

    private java.lang.String _fullName;

    private com.webratio.webapp.Order_FullNameBean _fullNameBean;

    private com.webratio.webapp.User _orderToUser;

    private java.util.Set _orderToOrderItem = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.Double getTotalAmount() {
        if (_totalAmount != null) {
            return _totalAmount;
        }
        com.webratio.webapp.Order_TotalAmountBean __totalAmount = this.getTotalAmountBean();
        if (__totalAmount != null) {
            return __totalAmount.getValue();
        }
        return _totalAmount;
    }

    public void setTotalAmount(java.lang.Double _totalAmount) {
        this._totalAmount = _totalAmount;
    }

    public com.webratio.webapp.Order_TotalAmountBean getTotalAmountBean() {
        return _totalAmountBean;
    }

    public void setTotalAmountBean(com.webratio.webapp.Order_TotalAmountBean _totalAmountBean) {
        this._totalAmountBean = _totalAmountBean;
    }

    public java.sql.Timestamp getDate() {
        return _date;
    }

    public void setDate(java.sql.Timestamp _date) {
        this._date = _date;
    }

    public java.lang.Boolean getStatus() {
        return _status;
    }

    public void setStatus(java.lang.Boolean _status) {
        this._status = _status;
    }

    public java.lang.String getFullName() {
        if (_fullName != null) {
            return _fullName;
        }
        com.webratio.webapp.Order_FullNameBean __fullName = this.getFullNameBean();
        if (__fullName != null) {
            return __fullName.getValue();
        }
        return _fullName;
    }

    public void setFullName(java.lang.String _fullName) {
        this._fullName = _fullName;
    }

    public com.webratio.webapp.Order_FullNameBean getFullNameBean() {
        return _fullNameBean;
    }

    public void setFullNameBean(com.webratio.webapp.Order_FullNameBean _fullNameBean) {
        this._fullNameBean = _fullNameBean;
    }

    public com.webratio.webapp.User getOrderToUser() {
        return _orderToUser;
    }

    public void setOrderToUser(com.webratio.webapp.User _orderToUser) {
        this._orderToUser = _orderToUser;
    }

    public java.util.Set getOrderToOrderItem() {
        return _orderToOrderItem;
    }

    public void setOrderToOrderItem(java.util.Set _orderToOrderItem) {
        this._orderToOrderItem = _orderToOrderItem;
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
        if (_totalAmount != null)
            sb.append("totalAmount=" + _totalAmount + ',');
        if (_date != null)
            sb.append("date=" + _date + ',');
        if (_status != null)
            sb.append("status=" + _status + ',');
        if (_fullName != null)
            sb.append("fullName=" + _fullName + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.Order)) {
            return false;
        }
        com.webratio.webapp.Order __other = (com.webratio.webapp.Order) obj;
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
