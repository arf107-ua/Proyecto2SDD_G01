package com.webratio.webapp.cart;

public class Cart implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.sql.Timestamp _date;

    private java.lang.Double _totalAmount;

    private com.webratio.webapp.cart.Cart_TotalAmountBean _totalAmountBean;

    private java.lang.Integer _WROWNERID;

    private java.util.Set _cartToItemCart = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.sql.Timestamp getDate() {
        return _date;
    }

    public void setDate(java.sql.Timestamp _date) {
        this._date = _date;
    }

    public java.lang.Double getTotalAmount() {
        if (_totalAmount != null) {
            return _totalAmount;
        }
        com.webratio.webapp.cart.Cart_TotalAmountBean __totalAmount = this.getTotalAmountBean();
        if (__totalAmount != null) {
            return __totalAmount.getValue();
        }
        return _totalAmount;
    }

    public void setTotalAmount(java.lang.Double _totalAmount) {
        this._totalAmount = _totalAmount;
    }

    public com.webratio.webapp.cart.Cart_TotalAmountBean getTotalAmountBean() {
        return _totalAmountBean;
    }

    public void setTotalAmountBean(com.webratio.webapp.cart.Cart_TotalAmountBean _totalAmountBean) {
        this._totalAmountBean = _totalAmountBean;
    }

    public java.lang.Integer getWROWNERID() {
        return _WROWNERID;
    }

    public void setWROWNERID(java.lang.Integer _WROWNERID) {
        this._WROWNERID = _WROWNERID;
    }

    public java.util.Set getCartToItemCart() {
        return _cartToItemCart;
    }

    public void setCartToItemCart(java.util.Set _cartToItemCart) {
        this._cartToItemCart = _cartToItemCart;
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
        if (_date != null)
            sb.append("date=" + _date + ',');
        if (_totalAmount != null)
            sb.append("totalAmount=" + _totalAmount + ',');
        if (_WROWNERID != null)
            sb.append("WROWNERID=" + _WROWNERID + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.cart.Cart)) {
            return false;
        }
        com.webratio.webapp.cart.Cart __other = (com.webratio.webapp.cart.Cart) obj;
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
