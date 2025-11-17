package com.entity;

public class Cart 
{
   private int cid;
   private int bid;
   private int uid;
   private String bookname;
   private String author; 
   private double price;
   private double total_price;
   public int getCid() {
	return cid;
   }
   public void setCid(int cid) {
	this.cid = cid;
   }
   public int getBid() {
	return bid;
   }
   public void setBid(int bid) {
	this.bid = bid;
   }
   public int getUid() {
	return uid;
   }
   public void setUid(int uid) {
	this.uid = uid;
   }
   public String getBookname() {
	return bookname;
   }
   public void setBookname(String bookname) {
	this.bookname = bookname;
   }
   public String getAuthor() {
	return author;
   }
   public void setAuthor(String author) {
	this.author = author;
   }
   public double getPrice() {
	return price;
   }
   public void setPrice(double price) {
	this.price = price;
   }
   public double getTotal_price() {
	return total_price;
   }
   public void setTotal_price(double total_price) {
	this.total_price = total_price;
   }
   
   
}
