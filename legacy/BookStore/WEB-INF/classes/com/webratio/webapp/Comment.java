package com.webratio.webapp;

public class Comment implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _comment;

    private java.sql.Clob _commentCLOB;

    private java.sql.Timestamp _addedOn;

    private com.webratio.webapp.Book _commentToBook;

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getComment() {
        return _comment;
    }

    public void setComment(java.lang.String _comment) {
        this._comment = _comment;
    }

    public java.sql.Clob getCommentCLOB() {
        return _commentCLOB;
    }

    public void setCommentCLOB(java.sql.Clob _commentCLOB) {
        this._commentCLOB = _commentCLOB;
    }

    public java.sql.Timestamp getAddedOn() {
        return _addedOn;
    }

    public void setAddedOn(java.sql.Timestamp _addedOn) {
        this._addedOn = _addedOn;
    }

    public com.webratio.webapp.Book getCommentToBook() {
        return _commentToBook;
    }

    public void setCommentToBook(com.webratio.webapp.Book _commentToBook) {
        this._commentToBook = _commentToBook;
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
        if (_comment != null)
            sb.append("comment=" + _comment + ',');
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
        if (!(obj instanceof com.webratio.webapp.Comment)) {
            return false;
        }
        com.webratio.webapp.Comment __other = (com.webratio.webapp.Comment) obj;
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
