package com.webratio.webapp;

public class OrderItem implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.Integer _quantity;

    private java.lang.Double _unitaryAmount;

    private java.lang.Double _partialAmount;

    private com.webratio.webapp.OrderItem_PartialAmountBean _partialAmountBean;

    private com.webratio.webapp.Order _orderItemToOrder;

    private com.webratio.webapp.Book _orderItemToBook;

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.Integer getQuantity() {
        return _quantity;
    }

    public void setQuantity(java.lang.Integer _quantity) {
        this._quantity = _quantity;
    }

    public java.lang.Double getUnitaryAmount() {
        if (_unitaryAmount != null) {
            return _unitaryAmount;
        }
        java.lang.Object role7Object = this.getOrderItemToBook();
        if (role7Object != null) {
            com.webratio.webapp.Book role7 = role7Object instanceof java.util.Set ? (((java.util.Set) role7Object).isEmpty() ? null
                    : (com.webratio.webapp.Book) ((java.util.Set) role7Object).iterator().next())
                    : (com.webratio.webapp.Book) role7Object;
            if (role7 != null) {
                com.webratio.webapp.Book_PriceBean __price = role7.getPriceBean();
                if (__price != null) {
                    return __price.getValue();
                }
            }
        }
        return _unitaryAmount;
    }

    public void setUnitaryAmount(java.lang.Double _unitaryAmount) {
        this._unitaryAmount = _unitaryAmount;
    }

    public java.lang.Double getPartialAmount() {
        if (_partialAmount != null) {
            return _partialAmount;
        }
        com.webratio.webapp.OrderItem_PartialAmountBean __partialAmount = this.getPartialAmountBean();
        if (__partialAmount != null) {
            return __partialAmount.getValue();
        }
        return _partialAmount;
    }

    public void setPartialAmount(java.lang.Double _partialAmount) {
        this._partialAmount = _partialAmount;
    }

    public com.webratio.webapp.OrderItem_PartialAmountBean getPartialAmountBean() {
        return _partialAmountBean;
    }

    public void setPartialAmountBean(com.webratio.webapp.OrderItem_PartialAmountBean _partialAmountBean) {
        this._partialAmountBean = _partialAmountBean;
    }

    public com.webratio.webapp.Order getOrderItemToOrder() {
        return _orderItemToOrder;
    }

    public void setOrderItemToOrder(com.webratio.webapp.Order _orderItemToOrder) {
        this._orderItemToOrder = _orderItemToOrder;
    }

    public com.webratio.webapp.Book getOrderItemToBook() {
        return _orderItemToBook;
    }

    public void setOrderItemToBook(com.webratio.webapp.Book _orderItemToBook) {
        this._orderItemToBook = _orderItemToBook;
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
        if (_quantity != null)
            sb.append("quantity=" + _quantity + ',');
        if (_unitaryAmount != null)
            sb.append("unitaryAmount=" + _unitaryAmount + ',');
        if (_partialAmount != null)
            sb.append("partialAmount=" + _partialAmount + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.OrderItem)) {
            return false;
        }
        com.webratio.webapp.OrderItem __other = (com.webratio.webapp.OrderItem) obj;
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
