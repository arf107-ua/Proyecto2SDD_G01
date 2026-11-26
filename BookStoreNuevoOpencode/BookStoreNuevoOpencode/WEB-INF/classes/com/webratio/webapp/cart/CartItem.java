package com.webratio.webapp.cart;

public class CartItem implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.Double _unitaryAmount;

    private java.lang.Double _partialAmount;

    private com.webratio.webapp.cart.CartItem_PartialAmountBean _partialAmountBean;

    private java.lang.String _product;

    private java.lang.Integer _quantity;

    private java.lang.String _title;

    private java.lang.String _coverThumbnailRef;

    private java.lang.Object _coverThumbnail;

    private java.lang.Integer _WROWNERID;

    private com.webratio.webapp.cart.Cart _itemCartToCart;

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.Double getUnitaryAmount() {
        return _unitaryAmount;
    }

    public void setUnitaryAmount(java.lang.Double _unitaryAmount) {
        this._unitaryAmount = _unitaryAmount;
    }

    public java.lang.Double getPartialAmount() {
        if (_partialAmount != null) {
            return _partialAmount;
        }
        com.webratio.webapp.cart.CartItem_PartialAmountBean __partialAmount = this.getPartialAmountBean();
        if (__partialAmount != null) {
            return __partialAmount.getValue();
        }
        return _partialAmount;
    }

    public void setPartialAmount(java.lang.Double _partialAmount) {
        this._partialAmount = _partialAmount;
    }

    public com.webratio.webapp.cart.CartItem_PartialAmountBean getPartialAmountBean() {
        return _partialAmountBean;
    }

    public void setPartialAmountBean(com.webratio.webapp.cart.CartItem_PartialAmountBean _partialAmountBean) {
        this._partialAmountBean = _partialAmountBean;
    }

    public java.lang.String getProduct() {
        return _product;
    }

    public void setProduct(java.lang.String _product) {
        this._product = _product;
    }

    public java.lang.Integer getQuantity() {
        return _quantity;
    }

    public void setQuantity(java.lang.Integer _quantity) {
        this._quantity = _quantity;
    }

    public java.lang.String getTitle() {
        return _title;
    }

    public void setTitle(java.lang.String _title) {
        this._title = _title;
    }

    public java.lang.String getCoverThumbnailRef() {
        return _coverThumbnailRef;
    }

    public void setCoverThumbnailRef(java.lang.String _coverThumbnailRef) {
        this._coverThumbnailRef = _coverThumbnailRef;
    }

    public java.lang.Object getCoverThumbnail() {
        return _coverThumbnail;
    }

    public void setCoverThumbnail(java.lang.Object _coverThumbnail) {
        this._coverThumbnail = _coverThumbnail;
    }

    public java.lang.Integer getWROWNERID() {
        return _WROWNERID;
    }

    public void setWROWNERID(java.lang.Integer _WROWNERID) {
        this._WROWNERID = _WROWNERID;
    }

    public com.webratio.webapp.cart.Cart getItemCartToCart() {
        return _itemCartToCart;
    }

    public void setItemCartToCart(com.webratio.webapp.cart.Cart _itemCartToCart) {
        this._itemCartToCart = _itemCartToCart;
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
        if (_unitaryAmount != null)
            sb.append("unitaryAmount=" + _unitaryAmount + ',');
        if (_partialAmount != null)
            sb.append("partialAmount=" + _partialAmount + ',');
        if (_product != null)
            sb.append("product=" + _product + ',');
        if (_quantity != null)
            sb.append("quantity=" + _quantity + ',');
        if (_title != null)
            sb.append("title=" + _title + ',');
        if (_coverThumbnail != null)
            sb.append("coverThumbnail=" + _coverThumbnail + ',');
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
        if (!(obj instanceof com.webratio.webapp.cart.CartItem)) {
            return false;
        }
        com.webratio.webapp.cart.CartItem __other = (com.webratio.webapp.cart.CartItem) obj;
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
