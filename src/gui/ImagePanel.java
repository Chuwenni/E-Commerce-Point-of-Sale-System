/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package gui;

/**
 *
 * @author User
 */
public class ImagePanel extends javax.swing.JPanel {

    protected String filename = "default";

    public ImagePanel() {
        
    }
    
    public void setFileName(String filename){
        this.filename = filename;
    }

    @Override
    protected void paintComponent(java.awt.Graphics g) {
        super.paintComponent(g);
        java.awt.Image img = java.awt.Toolkit.getDefaultToolkit().getImage(
                getClass().getResource("../resources/"+ this.filename + ".jpg"));
        g.drawImage(img, 0, 0, getWidth(), getHeight(), this);
    }
}
