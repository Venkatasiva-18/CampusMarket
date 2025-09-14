package studentmarketplace.model;

public class Product {
    public String userName;
    public String userEmail;
    public String productName;
    public String description;
    public double price;
    public int id;
    public String getUserName() {
		return userName;
	}
	public void setUserName(String userName) {
		this.userName = userName;
	}
	public String getUserEmail() {
		return userEmail;
	}
	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}
	public String getProductName() {
		return productName;
	}
	public void setProductName(String productName) {
		this.productName = productName;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public String getAuction() {
		return auction;
	}
	public void setAuction(String auction) {
		this.auction = auction;
	}
	public String getAuctionTime() {
		return auctionTime;
	}
	public void setAuctionTime(String auctionTime) {
		this.auctionTime = auctionTime;
	}
	public String getAuctionPlace() {
		return auctionPlace;
	}
	public void setAuctionPlace(String auctionPlace) {
		this.auctionPlace = auctionPlace;
	}
	public byte[] getImage() {
		return image;
	}
	public void setImage(byte[] image) {
		this.image = image;
	}
	public String auction;
    public String auctionTime;
    public String auctionPlace;
    public byte[] image; // store image as byte[]
	public void setId(int int1) {
		this.id=id;
		// TODO Auto-generated method stub
		
	}
	public int getId() {
		return id;
	}
}
