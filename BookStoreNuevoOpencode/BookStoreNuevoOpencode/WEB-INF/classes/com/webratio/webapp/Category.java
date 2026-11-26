package com.webratio.webapp;

public class Category implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _category;

    private java.lang.Integer _hasParent;

    private com.webratio.webapp.Category_HasParentBean _hasParentBean;

    private java.lang.Integer _books;

    private com.webratio.webapp.Category_BooksBean _booksBean;

    private java.util.Set _categoryToBook = new java.util.HashSet();

    private java.util.Set _categoryToSubCategory = new java.util.HashSet();

    private com.webratio.webapp.Category _subCategoryToCategory;

    private java.util.Set _categoryToRelatedCategory = new java.util.HashSet();

    private java.util.Set _relatedCategoryToCategory = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getCategory() {
        return _category;
    }

    public void setCategory(java.lang.String _category) {
        this._category = _category;
    }

    public java.lang.Integer getHasParent() {
        if (_hasParent != null) {
            return _hasParent;
        }
        com.webratio.webapp.Category_HasParentBean __hasParent = this.getHasParentBean();
        if (__hasParent != null) {
            return __hasParent.getValue();
        }
        return _hasParent;
    }

    public void setHasParent(java.lang.Integer _hasParent) {
        this._hasParent = _hasParent;
    }

    public com.webratio.webapp.Category_HasParentBean getHasParentBean() {
        return _hasParentBean;
    }

    public void setHasParentBean(com.webratio.webapp.Category_HasParentBean _hasParentBean) {
        this._hasParentBean = _hasParentBean;
    }

    public java.lang.Integer getBooks() {
        if (_books != null) {
            return _books;
        }
        com.webratio.webapp.Category_BooksBean __books = this.getBooksBean();
        if (__books != null) {
            return __books.getValue();
        }
        return _books;
    }

    public void setBooks(java.lang.Integer _books) {
        this._books = _books;
    }

    public com.webratio.webapp.Category_BooksBean getBooksBean() {
        return _booksBean;
    }

    public void setBooksBean(com.webratio.webapp.Category_BooksBean _booksBean) {
        this._booksBean = _booksBean;
    }

    public java.util.Set getCategoryToBook() {
        return _categoryToBook;
    }

    public void setCategoryToBook(java.util.Set _categoryToBook) {
        this._categoryToBook = _categoryToBook;
    }

    public java.util.Set getCategoryToSubCategory() {
        return _categoryToSubCategory;
    }

    public void setCategoryToSubCategory(java.util.Set _categoryToSubCategory) {
        this._categoryToSubCategory = _categoryToSubCategory;
    }

    public com.webratio.webapp.Category getSubCategoryToCategory() {
        return _subCategoryToCategory;
    }

    public void setSubCategoryToCategory(com.webratio.webapp.Category _subCategoryToCategory) {
        this._subCategoryToCategory = _subCategoryToCategory;
    }

    public java.util.Set getCategoryToRelatedCategory() {
        return _categoryToRelatedCategory;
    }

    public void setCategoryToRelatedCategory(java.util.Set _categoryToRelatedCategory) {
        this._categoryToRelatedCategory = _categoryToRelatedCategory;
    }

    public java.util.Set getRelatedCategoryToCategory() {
        return _relatedCategoryToCategory;
    }

    public void setRelatedCategoryToCategory(java.util.Set _relatedCategoryToCategory) {
        this._relatedCategoryToCategory = _relatedCategoryToCategory;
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
        if (_category != null)
            sb.append("category=" + _category + ',');
        if (_hasParent != null)
            sb.append("hasParent=" + _hasParent + ',');
        if (_books != null)
            sb.append("books=" + _books + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.Category)) {
            return false;
        }
        com.webratio.webapp.Category __other = (com.webratio.webapp.Category) obj;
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
