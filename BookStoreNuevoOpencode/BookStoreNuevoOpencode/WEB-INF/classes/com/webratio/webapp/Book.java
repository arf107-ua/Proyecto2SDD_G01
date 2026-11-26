package com.webratio.webapp;

public class Book implements java.io.Serializable {
    /** Serial version identifier. */
    private static final long serialVersionUID = 1L;

    private java.lang.Integer _oid;

    private java.lang.String _isbn;

    private java.lang.String _description;

    private java.sql.Clob _descriptionCLOB;

    private java.lang.String _title;

    private java.lang.Double _listPrice;

    private java.lang.String _coverThumbnailRef;

    private java.lang.Object _coverThumbnail;

    private java.lang.Boolean _highlighted;

    private java.lang.Double _price;

    private com.webratio.webapp.Book_PriceBean _priceBean;

    private java.lang.Double _saving;

    private com.webratio.webapp.Book_SavingBean _savingBean;

    private java.lang.String _coverRef;

    private java.lang.Object _cover;

    private java.lang.Double _discount;

    private java.lang.String _language;

    private java.lang.String _pages;

    private java.lang.String _published;

    private java.lang.Integer _comments;

    private com.webratio.webapp.Book_CommentsBean _commentsBean;

    private java.lang.Integer _rewiews;

    private com.webratio.webapp.Book_RewiewsBean _rewiewsBean;

    private java.lang.String _authorsList;

    private java.lang.String _category;

    private java.lang.Integer _rating;

    private com.webratio.webapp.Category _bookToCategory;

    private java.util.Set _bookToRelatedBooks = new java.util.HashSet();

    private java.util.Set _relatedBooksToBook = new java.util.HashSet();

    private java.util.Set _bookToEditorialReview = new java.util.HashSet();

    private java.util.Set _bookToComment = new java.util.HashSet();

    private java.util.Set _bookToAuthor = new java.util.HashSet();

    private java.util.Set _bookToOrderItem = new java.util.HashSet();

    private float _searchScore;

    public java.lang.Integer getOid() {
        return _oid;
    }

    public void setOid(java.lang.Integer _oid) {
        this._oid = _oid;
    }

    public java.lang.String getIsbn() {
        return _isbn;
    }

    public void setIsbn(java.lang.String _isbn) {
        this._isbn = _isbn;
    }

    public java.lang.String getDescription() {
        return _description;
    }

    public void setDescription(java.lang.String _description) {
        this._description = _description;
    }

    public java.sql.Clob getDescriptionCLOB() {
        return _descriptionCLOB;
    }

    public void setDescriptionCLOB(java.sql.Clob _descriptionCLOB) {
        this._descriptionCLOB = _descriptionCLOB;
    }

    public java.lang.String getTitle() {
        return _title;
    }

    public void setTitle(java.lang.String _title) {
        this._title = _title;
    }

    public java.lang.Double getListPrice() {
        return _listPrice;
    }

    public void setListPrice(java.lang.Double _listPrice) {
        this._listPrice = _listPrice;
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

    public java.lang.Boolean getHighlighted() {
        return _highlighted;
    }

    public void setHighlighted(java.lang.Boolean _highlighted) {
        this._highlighted = _highlighted;
    }

    public java.lang.Double getPrice() {
        if (_price != null) {
            return _price;
        }
        com.webratio.webapp.Book_PriceBean __price = this.getPriceBean();
        if (__price != null) {
            return __price.getValue();
        }
        return _price;
    }

    public void setPrice(java.lang.Double _price) {
        this._price = _price;
    }

    public com.webratio.webapp.Book_PriceBean getPriceBean() {
        return _priceBean;
    }

    public void setPriceBean(com.webratio.webapp.Book_PriceBean _priceBean) {
        this._priceBean = _priceBean;
    }

    public java.lang.Double getSaving() {
        if (_saving != null) {
            return _saving;
        }
        com.webratio.webapp.Book_SavingBean __saving = this.getSavingBean();
        if (__saving != null) {
            return __saving.getValue();
        }
        return _saving;
    }

    public void setSaving(java.lang.Double _saving) {
        this._saving = _saving;
    }

    public com.webratio.webapp.Book_SavingBean getSavingBean() {
        return _savingBean;
    }

    public void setSavingBean(com.webratio.webapp.Book_SavingBean _savingBean) {
        this._savingBean = _savingBean;
    }

    public java.lang.String getCoverRef() {
        return _coverRef;
    }

    public void setCoverRef(java.lang.String _coverRef) {
        this._coverRef = _coverRef;
    }

    public java.lang.Object getCover() {
        return _cover;
    }

    public void setCover(java.lang.Object _cover) {
        this._cover = _cover;
    }

    public java.lang.Double getDiscount() {
        return _discount;
    }

    public void setDiscount(java.lang.Double _discount) {
        this._discount = _discount;
    }

    public java.lang.String getLanguage() {
        return _language;
    }

    public void setLanguage(java.lang.String _language) {
        this._language = _language;
    }

    public java.lang.String getPages() {
        return _pages;
    }

    public void setPages(java.lang.String _pages) {
        this._pages = _pages;
    }

    public java.lang.String getPublished() {
        return _published;
    }

    public void setPublished(java.lang.String _published) {
        this._published = _published;
    }

    public java.lang.Integer getComments() {
        if (_comments != null) {
            return _comments;
        }
        com.webratio.webapp.Book_CommentsBean __comments = this.getCommentsBean();
        if (__comments != null) {
            return __comments.getValue();
        }
        return _comments;
    }

    public void setComments(java.lang.Integer _comments) {
        this._comments = _comments;
    }

    public com.webratio.webapp.Book_CommentsBean getCommentsBean() {
        return _commentsBean;
    }

    public void setCommentsBean(com.webratio.webapp.Book_CommentsBean _commentsBean) {
        this._commentsBean = _commentsBean;
    }

    public java.lang.Integer getRewiews() {
        if (_rewiews != null) {
            return _rewiews;
        }
        com.webratio.webapp.Book_RewiewsBean __rewiews = this.getRewiewsBean();
        if (__rewiews != null) {
            return __rewiews.getValue();
        }
        return _rewiews;
    }

    public void setRewiews(java.lang.Integer _rewiews) {
        this._rewiews = _rewiews;
    }

    public com.webratio.webapp.Book_RewiewsBean getRewiewsBean() {
        return _rewiewsBean;
    }

    public void setRewiewsBean(com.webratio.webapp.Book_RewiewsBean _rewiewsBean) {
        this._rewiewsBean = _rewiewsBean;
    }

    public java.lang.String getAuthorsList() {
        return _authorsList;
    }

    public void setAuthorsList(java.lang.String _authorsList) {
        this._authorsList = _authorsList;
    }

    public java.lang.String getCategory() {
        if (_category != null) {
            return _category;
        }
        java.lang.Object rel8Object = this.getBookToCategory();
        if (rel8Object != null) {
            com.webratio.webapp.Category rel8 = rel8Object instanceof java.util.Set ? (((java.util.Set) rel8Object).isEmpty() ? null
                    : (com.webratio.webapp.Category) ((java.util.Set) rel8Object).iterator().next())
                    : (com.webratio.webapp.Category) rel8Object;
            if (rel8 != null) {
                return rel8.getCategory();
            }
        }
        return _category;
    }

    public void setCategory(java.lang.String _category) {
        this._category = _category;
    }

    public java.lang.Integer getRating() {
        return _rating;
    }

    public void setRating(java.lang.Integer _rating) {
        this._rating = _rating;
    }

    public com.webratio.webapp.Category getBookToCategory() {
        return _bookToCategory;
    }

    public void setBookToCategory(com.webratio.webapp.Category _bookToCategory) {
        this._bookToCategory = _bookToCategory;
    }

    public java.util.Set getBookToRelatedBooks() {
        return _bookToRelatedBooks;
    }

    public void setBookToRelatedBooks(java.util.Set _bookToRelatedBooks) {
        this._bookToRelatedBooks = _bookToRelatedBooks;
    }

    public java.util.Set getRelatedBooksToBook() {
        return _relatedBooksToBook;
    }

    public void setRelatedBooksToBook(java.util.Set _relatedBooksToBook) {
        this._relatedBooksToBook = _relatedBooksToBook;
    }

    public java.util.Set getBookToEditorialReview() {
        return _bookToEditorialReview;
    }

    public void setBookToEditorialReview(java.util.Set _bookToEditorialReview) {
        this._bookToEditorialReview = _bookToEditorialReview;
    }

    public java.util.Set getBookToComment() {
        return _bookToComment;
    }

    public void setBookToComment(java.util.Set _bookToComment) {
        this._bookToComment = _bookToComment;
    }

    public java.util.Set getBookToAuthor() {
        return _bookToAuthor;
    }

    public void setBookToAuthor(java.util.Set _bookToAuthor) {
        this._bookToAuthor = _bookToAuthor;
    }

    public java.util.Set getBookToOrderItem() {
        return _bookToOrderItem;
    }

    public void setBookToOrderItem(java.util.Set _bookToOrderItem) {
        this._bookToOrderItem = _bookToOrderItem;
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
        if (_isbn != null)
            sb.append("isbn=" + _isbn + ',');
        if (_description != null)
            sb.append("description=" + _description + ',');
        if (_title != null)
            sb.append("title=" + _title + ',');
        if (_listPrice != null)
            sb.append("listPrice=" + _listPrice + ',');
        if (_coverThumbnail != null)
            sb.append("coverThumbnail=" + _coverThumbnail + ',');
        if (_highlighted != null)
            sb.append("highlighted=" + _highlighted + ',');
        if (_price != null)
            sb.append("price=" + _price + ',');
        if (_saving != null)
            sb.append("saving=" + _saving + ',');
        if (_cover != null)
            sb.append("cover=" + _cover + ',');
        if (_discount != null)
            sb.append("discount=" + _discount + ',');
        if (_language != null)
            sb.append("language=" + _language + ',');
        if (_pages != null)
            sb.append("pages=" + _pages + ',');
        if (_published != null)
            sb.append("published=" + _published + ',');
        if (_comments != null)
            sb.append("comments=" + _comments + ',');
        if (_rewiews != null)
            sb.append("rewiews=" + _rewiews + ',');
        if (_authorsList != null)
            sb.append("authorsList=" + _authorsList + ',');
        if (_category != null)
            sb.append("category=" + _category + ',');
        if (_rating != null)
            sb.append("rating=" + _rating + ',');
        n = sb.length() - 1;
        if (sb.charAt(n) == ',') {
            sb.setCharAt(n, ']');
        } else if (sb.charAt(n) == '[') {
            sb.deleteCharAt(n);
        }
        return sb.toString();
    }

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof com.webratio.webapp.Book)) {
            return false;
        }
        com.webratio.webapp.Book __other = (com.webratio.webapp.Book) obj;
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
