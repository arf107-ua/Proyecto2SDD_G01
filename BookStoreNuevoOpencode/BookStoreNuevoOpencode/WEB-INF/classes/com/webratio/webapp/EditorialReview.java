package com.webratio.webapp;

public class EditorialReview implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _reviewer;

    private java.lang.String _review;

    private java.sql.Clob _reviewCLOB;

    private java.sql.Timestamp _addedOn;

    private com.webratio.webapp.Book _editorialReviewToBook;

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getReviewer() {
        return _reviewer;
    }

    public void setReviewer(java.lang.String _reviewer) {
        this._reviewer = _reviewer;
    }

    public java.lang.String getReview() {
        return _review;
    }

    public void setReview(java.lang.String _review) {
        this._review = _review;
    }

    public java.sql.Clob getReviewCLOB() {
        return _reviewCLOB;
    }

    public void setReviewCLOB(java.sql.Clob _reviewCLOB) {
        this._reviewCLOB = _reviewCLOB;
    }

    public java.sql.Timestamp getAddedOn() {
        return _addedOn;
    }

    public void setAddedOn(java.sql.Timestamp _addedOn) {
        this._addedOn = _addedOn;
    }

    public com.webratio.webapp.Book getEditorialReviewToBook() {
        return _editorialReviewToBook;
    }

    public void setEditorialReviewToBook(com.webratio.webapp.Book _editorialReviewToBook) {
        this._editorialReviewToBook = _editorialReviewToBook;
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
        if (_reviewer != null)
            sb.append("reviewer=" + _reviewer + ',');
        if (_review != null)
            sb.append("review=" + _review + ',');
        if (_addedOn != null)
            sb.append("addedOn=" + _addedOn + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.EditorialReview)) {
            return false;
        }
        com.webratio.webapp.EditorialReview __other = (com.webratio.webapp.EditorialReview) obj;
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
