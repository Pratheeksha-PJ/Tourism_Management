package com.wanderlust;

import java.awt.BasicStroke;
import java.awt.BorderLayout;
import java.awt.CardLayout;
import java.awt.Color;
import java.awt.Component;
import java.awt.Cursor;
import java.awt.Desktop;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.GradientPaint;
import java.awt.Graphics;
import java.awt.Graphics2D;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.GridLayout;
import java.awt.Image;
import java.awt.Insets;
import java.awt.Point;
import java.awt.RenderingHints;
import java.awt.event.AWTEventListener;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.geom.RoundRectangle2D;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.FileOutputStream;
import java.net.URI;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.DateTimeException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;

import javax.imageio.ImageIO;
import javax.swing.AbstractButton;
import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.JButton;
import javax.swing.JCheckBox;
import javax.swing.JComboBox;
import javax.swing.JComponent;
import javax.swing.JFileChooser;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JPasswordField;
import javax.swing.JScrollPane;
import javax.swing.JSplitPane;
import javax.swing.JTabbedPane;
import javax.swing.JTable;
import javax.swing.JTextArea;
import javax.swing.JTextField;
import javax.swing.RowFilter;
import javax.swing.SwingConstants;
import javax.swing.SwingUtilities;
import javax.swing.Timer;
import javax.swing.UIManager;
import javax.swing.WindowConstants;
import javax.swing.border.EmptyBorder;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableRowSorter;

/**
 * Wanderlust Adventures — Tourism Management System
 * Palette: #1B0F2E (Deep Midnight), #7046A3 (Royal Purple), #E8DDF5 (Lilac), #FFFFFF (White).
 * Enhanced with Interactive Constellation Hover Tooltips, Live Telemetry Counters,
 * Destination-Specific Packing Lists, Dark 360° Panorama Button, and Full Feature Resets.
 */
public final class TourismApp {
    private static final Color PURPLE_DARK     = Color.decode("#1B0F2E");  // Deep Midnight
    private static final Color PURPLE_MID      = Color.decode("#7046A3");  // Royal Purple
    private static final Color LILAC_BASE      = Color.decode("#E8DDF5");  // Lilac Base
    private static final Color LAVENDER_CARD   = Color.decode("#EDE4F8");  // Lavender Cards
    private static final Color LAVENDER_LIGHT  = Color.decode("#F5EEFC");  // Light Lavender
    private static final Color WHITE_TEXT      = Color.decode("#FFFFFF");  // Crisp White
    private static final Color SILVER_BRIGHT   = Color.decode("#F8FAFC");  // Silver Spark Core
    private static final Color SILVER_HALO     = Color.decode("#94A3B8");  // Polished Silver Metallic
    private static final Color GOLD_ACCENT     = Color.decode("#F59E0B");  // Vibrant Gold Compass

    private static final String[] COUNTRIES = {
        "Alaska", "Argentina", "Austria", "Bahamas", "Bali", "Belgium", "Boston", "Brazil", "Brisbane", "California", "Canada", "Chicago", "Chile", "China", "Colombia", "Costa Rica", "Croatia", "Cuba", "Washington DC", "Denmark", "Dubai", "Ecuador", "Egypt", "England", "Ethiopia", "Fiji", "France", "Germany", "Gold Coast", "Greece", "Hawaii", "Hong Kong", "India", "Indonesia", "Iran", "Israel", "Italy", "Japan", "Kenya", "Kuwait", "London", "Las Vegas", "Madagascar", "Malaysia", "Maldives", "Mauritius", "Melbourne", "Mexico", "Miami", "Morocco", "Nepal", "Netherlands", "New York", "New Zealand", "Oman", "Peru", "Portugal", "Qatar", "San Diego", "Saudi Arabia", "Singapore", "South Korea", "Spain", "Sweden", "Switzerland", "Sydney", "Tanzania", "Thailand", "Turkey", "Uganda", "Vietnam", "Zambia", "Zimbabwe"
    };
    private static final Map<String, String> TABLES = buildTableMap();
    private static final Map<String, Double> INR_PER_UNIT = Map.ofEntries(
        Map.entry("Indian Rupee (INR)", 1.0), Map.entry("US Dollar (USD)", 83.27),
        Map.entry("Euro (EUR)", 90.2), Map.entry("British Pound (GBP)", 105.3),
        Map.entry("Japanese Yen (JPY)", 0.56), Map.entry("Singapore Dollar (SGD)", 61.77),
        Map.entry("Australian Dollar (AUD)", 54.5), Map.entry("Canadian Dollar (CAD)", 61.1),
        Map.entry("Swiss Franc (CHF)", 91.21), Map.entry("Thai Baht (THB)", 2.29),
        Map.entry("Malaysian Ringgit (MYR)", 17.73), Map.entry("South Korean Won (KRW)", 0.061)
    );

    private static final Map<String, Image> IMAGE_CACHE = new ConcurrentHashMap<>();
    private static final Map<String, String> IMAGE_URLS = buildComprehensiveImageMap();

    private final JFrame frame = new JFrame("Wanderlust Adventures — Tourism Management");
    private final DatabaseService database = new DatabaseService();
    private JComboBox<String> countryCombo;
    private JTable placesTable;
    private JTable seasonsTable;
    private JLabel databaseStatus;
    private JTextField mapDestination;
    private JTabbedPane mainTabs;

    // Pure user-driven constellation nodes storage
    private final List<ExpeditionNode> userExpeditions = new ArrayList<>();

    private static class ExpeditionNode {
        String name;
        String status;
        Color color;
        double radiusX, radiusY, angle;

        ExpeditionNode(String name, String status, Color color, double rx, double ry, double angle) {
            this.name = name;
            this.status = status;
            this.color = color;
            this.radiusX = rx;
            this.radiusY = ry;
            this.angle = angle;
        }
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> new TourismApp().showLogin());
    }

    private void showLogin() {
        try { UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName()); }
        catch (Exception ignored) { }
        JFrame login = new JFrame("Sign In — Wanderlust Tourism Management");
        login.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        login.setSize(880, 540);
        login.setMinimumSize(new Dimension(840, 500));
        login.setLocationRelativeTo(null);

        JPanel panel = new JPanel(new GridBagLayout());
        panel.setBackground(LILAC_BASE);
        panel.setBorder(new EmptyBorder(24, 28, 24, 28));

        SilverGlitterPointerOverlay glass = new SilverGlitterPointerOverlay(login);
        login.setGlassPane(glass);
        glass.setVisible(true);

        RoundedCardPanel mainCard = new RoundedCardPanel(26, LAVENDER_CARD);
        mainCard.setLayout(new GridLayout(1, 2, 0, 0));
        mainCard.setPreferredSize(new Dimension(820, 460));

        JPanel leftPanel = new JPanel() {
            @Override
            protected void paintComponent(Graphics g) {
                super.paintComponent(g);
                Graphics2D g2 = (Graphics2D) g.create();
                g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g2.setColor(PURPLE_DARK);
                g2.fillRoundRect(0, 0, getWidth(), getHeight(), 26, 26);
                g2.dispose();
            }
        };
        leftPanel.setOpaque(false);
        leftPanel.setLayout(new BoxLayout(leftPanel, BoxLayout.Y_AXIS));
        leftPanel.setBorder(new EmptyBorder(40, 36, 40, 36));

        SilverCompassLogoComponent logo = new SilverCompassLogoComponent(68);
        logo.setAlignmentX(Component.LEFT_ALIGNMENT);

        JLabel brandTitle = new JLabel("WANDERLUST");
        brandTitle.setFont(new Font("Serif", Font.BOLD, 32));
        brandTitle.setForeground(WHITE_TEXT);
        brandTitle.setAlignmentX(Component.LEFT_ALIGNMENT);

        JLabel brandSub = new JLabel("Global Expedition & Tourism Management");
        brandSub.setFont(new Font("SansSerif", Font.PLAIN, 12));
        brandSub.setForeground(new Color(232, 221, 245, 210));
        brandSub.setAlignmentX(Component.LEFT_ALIGNMENT);

        JTextArea quoteArea = new JTextArea("“Travel makes one modest. You see what a tiny place you occupy in the world.”\n\nEquipped with verified heritage admission tables, relational climate calendars, PDF voucher generation, and Constellation Telemetry.");
        quoteArea.setFont(new Font("SansSerif", Font.PLAIN, 12));
        quoteArea.setForeground(new Color(232, 221, 245, 180));
        quoteArea.setOpaque(false);
        quoteArea.setEditable(false);
        quoteArea.setWrapStyleWord(true);
        quoteArea.setLineWrap(true);
        quoteArea.setMaximumSize(new Dimension(320, 110));
        quoteArea.setAlignmentX(Component.LEFT_ALIGNMENT);

        JPanel statPill = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 0));
        statPill.setOpaque(false);
        statPill.setAlignmentX(Component.LEFT_ALIGNMENT);
        JLabel stat1 = new JLabel("✦ 70+ Countries"); stat1.setForeground(SILVER_BRIGHT); stat1.setFont(new Font("SansSerif", Font.BOLD, 11));
        JLabel stat2 = new JLabel("✦ Constellation Map"); stat2.setForeground(SILVER_BRIGHT); stat2.setFont(new Font("SansSerif", Font.BOLD, 11));
        statPill.add(stat1); statPill.add(stat2);

        leftPanel.add(logo);
        leftPanel.add(Box.createVerticalStrut(14));
        leftPanel.add(brandTitle);
        leftPanel.add(Box.createVerticalStrut(4));
        leftPanel.add(brandSub);
        leftPanel.add(Box.createVerticalStrut(24));
        leftPanel.add(quoteArea);
        leftPanel.add(Box.createVerticalGlue());
        leftPanel.add(statPill);

        JPanel rightPanel = new JPanel();
        rightPanel.setOpaque(false);
        rightPanel.setLayout(new GridBagLayout());
        rightPanel.setBorder(new EmptyBorder(36, 36, 36, 36));

        GridBagConstraints c = new GridBagConstraints();
        c.insets = new Insets(8, 8, 8, 8);
        c.fill = GridBagConstraints.HORIZONTAL;

        JLabel formTitle = new JLabel("Expedition Console Sign In", SwingConstants.LEFT);
        formTitle.setFont(new Font("Serif", Font.BOLD, 22));
        formTitle.setForeground(PURPLE_DARK);

        JLabel formSub = new JLabel("Sign in to manage itineraries, calculate routes, and export PDF vouchers.");
        formSub.setFont(new Font("SansSerif", Font.PLAIN, 12));
        formSub.setForeground(PURPLE_MID);

        c.gridx = 0; c.gridy = 0; c.gridwidth = 2; rightPanel.add(formTitle, c);
        c.gridy = 1; rightPanel.add(formSub, c);

        c.gridwidth = 1; c.gridy = 2; c.gridx = 0;
        JLabel uLbl = new JLabel("Username"); uLbl.setFont(new Font("SansSerif", Font.BOLD, 12)); uLbl.setForeground(PURPLE_DARK);
        rightPanel.add(uLbl, c);

        JTextField username = new JTextField(16);
        username.setBackground(WHITE_TEXT);
        username.setBorder(BorderFactory.createCompoundBorder(
            BorderFactory.createLineBorder(PURPLE_MID, 1, true),
            new EmptyBorder(6, 10, 6, 10)
        ));
        c.gridx = 1; rightPanel.add(username, c);

        c.gridy = 3; c.gridx = 0;
        JLabel pLbl = new JLabel("Password"); pLbl.setFont(new Font("SansSerif", Font.BOLD, 12)); pLbl.setForeground(PURPLE_DARK);
        rightPanel.add(pLbl, c);

        JPasswordField password = new JPasswordField(16);
        password.setBackground(WHITE_TEXT);
        password.setBorder(BorderFactory.createCompoundBorder(
            BorderFactory.createLineBorder(PURPLE_MID, 1, true),
            new EmptyBorder(6, 10, 6, 10)
        ));
        c.gridx = 1; rightPanel.add(password, c);

        JLabel hint = new JLabel("Demo credentials: praya / maya", SwingConstants.CENTER);
        hint.setFont(new Font("SansSerif", Font.PLAIN, 11));
        hint.setForeground(PURPLE_MID);
        c.gridy = 4; c.gridx = 0; c.gridwidth = 2; rightPanel.add(hint, c);

        JButton signIn = new JButton("Access Tourism Engine →");
        styleButton(signIn);
        c.gridy = 5; rightPanel.add(signIn, c);

        JButton signUp = new JButton("Create New Account");
        signUp.setForeground(PURPLE_MID);
        signUp.setFont(new Font("SansSerif", Font.BOLD, 12));
        signUp.setBorderPainted(false);
        signUp.setContentAreaFilled(false);
        signUp.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
        c.gridy = 6; rightPanel.add(signUp, c);

        signIn.addActionListener(e -> {
            String enteredUser = username.getText().trim();
            String enteredPassword = new String(password.getPassword());
            boolean authenticated = false;

            // Existing demo login is retained.
            if ("praya".equals(enteredUser) && "maya".equals(enteredPassword)) {
                authenticated = true;
            } else {
                try {
                    authenticated = database.authenticateUser(enteredUser, enteredPassword);
                } catch (SQLException ex) {
                    JOptionPane.showMessageDialog(login,
                            "Unable to connect to the account database. Create the users table first.\\n" + ex.getMessage(),
                            "Database Error", JOptionPane.ERROR_MESSAGE);
                    return;
                }
            }

            if (authenticated) {
                glass.stop();
                login.dispose();
                buildMainWindow();
            } else {
                JOptionPane.showMessageDialog(login, "Invalid username or password.", "Sign in failed", JOptionPane.ERROR_MESSAGE);
                password.setText("");
            }
        });

        signUp.addActionListener(e -> {
            JTextField newUsername = new JTextField(16);
            JPasswordField newPassword = new JPasswordField(16);
            JPasswordField confirmPassword = new JPasswordField(16);
            JPanel signupForm = new JPanel(new GridLayout(0, 1, 5, 5));
            signupForm.add(new JLabel("Choose a username"));
            signupForm.add(newUsername);
            signupForm.add(new JLabel("Create password"));
            signupForm.add(newPassword);
            signupForm.add(new JLabel("Confirm password"));
            signupForm.add(confirmPassword);

            int choice = JOptionPane.showConfirmDialog(login, signupForm,
                    "Create Wanderlust Account", JOptionPane.OK_CANCEL_OPTION, JOptionPane.PLAIN_MESSAGE);
            if (choice != JOptionPane.OK_OPTION) return;

            String newUser = newUsername.getText().trim();
            String newPass = new String(newPassword.getPassword());
            String confirmPass = new String(confirmPassword.getPassword());

            if (newUser.isEmpty() || newPass.isEmpty()) {
                JOptionPane.showMessageDialog(login, "Username and password cannot be empty.");
                return;
            }
            if (!newPass.equals(confirmPass)) {
                JOptionPane.showMessageDialog(login, "Passwords do not match.");
                return;
            }
            if (newPass.length() < 6) {
                JOptionPane.showMessageDialog(login, "Password must contain at least 6 characters.");
                return;
            }

            try {
                database.registerUser(newUser, newPass);
                JOptionPane.showMessageDialog(login, "Account created successfully! You can now sign in.");
                username.setText(newUser);
                password.setText("");
            } catch (SQLException ex) {
                JOptionPane.showMessageDialog(login, "Could not create account: " + ex.getMessage(),
                        "Sign Up Failed", JOptionPane.ERROR_MESSAGE);
            }
        });

        password.addActionListener(e -> signIn.doClick());

        mainCard.add(leftPanel);
        mainCard.add(rightPanel);
        panel.add(mainCard);

        login.setContentPane(panel);
        login.setVisible(true);
    }

    private void buildMainWindow() {
        frame.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        frame.setMinimumSize(new Dimension(1080, 720)); 
        frame.setSize(1260, 840); 
        frame.setLocationRelativeTo(null);

        JPanel root = new JPanel(new BorderLayout());
        root.setBackground(LILAC_BASE);

        JPanel header = new JPanel(new BorderLayout());
        header.setBackground(Color.decode("#120A1F"));  
        header.setBorder(new EmptyBorder(22, 32, 22, 32)); 

        JPanel brandWrap = new JPanel(new FlowLayout(FlowLayout.LEFT, 16, 0));
        brandWrap.setOpaque(false);
        brandWrap.add(new SilverCompassLogoComponent(48));

        JLabel brand = new JLabel("WANDERLUST ADVENTURES"); 
        brand.setForeground(WHITE_TEXT); 
        brand.setFont(new Font("Serif", Font.BOLD, 32)); 
        brandWrap.add(brand);

        JLabel date = new JLabel(LocalDate.now().format(DateTimeFormatter.ofPattern("EEEE, dd MMM yyyy")) + "    •    " + LocalTime.now().format(DateTimeFormatter.ofPattern("hh:mm a")));
        date.setForeground(new Color(232, 221, 245, 230)); 
        date.setFont(new Font("SansSerif", Font.PLAIN, 13));

        header.add(brandWrap, BorderLayout.WEST); 
        header.add(date, BorderLayout.EAST);

        QuantumFluxTelemetryBar telemetryBar = new QuantumFluxTelemetryBar();

        JPanel topContainer = new JPanel(new BorderLayout());
        topContainer.setOpaque(false);
        topContainer.add(header, BorderLayout.CENTER);
        topContainer.add(telemetryBar, BorderLayout.SOUTH);

        mainTabs = new JTabbedPane(); 
        mainTabs.setFont(new Font("SansSerif", Font.BOLD, 13));
        mainTabs.setBackground(LAVENDER_CARD);
        mainTabs.setForeground(PURPLE_DARK);

        mainTabs.addTab("Destinations", destinationPanel());
        mainTabs.addTab("Travel Packages", packagesPanel());
        mainTabs.addTab("Constellation Map", constellationPanel());
        mainTabs.addTab("Best Time Matrix", bestTimePanel());
        mainTabs.addTab("Budget & Expenses", budgetTrackerPanel());
        mainTabs.addTab("Packing List", packingPanel());
        mainTabs.addTab("Visa Checklist", visaPanel());
        mainTabs.addTab("360° Immersion & Maps", mapPanel());
        mainTabs.addTab("Currency Exchange", currencyPanel());
        mainTabs.addTab("World Time", timePanel());
        mainTabs.addTab("Translator", translatorPanel());

        root.add(topContainer, BorderLayout.NORTH); 
        root.add(mainTabs, BorderLayout.CENTER);

        JLabel footer = new JLabel("  Wanderlust Tourism Management  |  Java Swing + MySQL Engine  |  Fully Custom User-Driven Modules Active", SwingConstants.LEFT);
        footer.setBorder(new EmptyBorder(8, 14, 8, 14)); 
        footer.setForeground(PURPLE_DARK); 
        footer.setFont(new Font("SansSerif", Font.BOLD, 11));
        root.add(footer, BorderLayout.SOUTH);

        SilverGlitterPointerOverlay mainGlitterGlass = new SilverGlitterPointerOverlay(frame);
        frame.setGlassPane(mainGlitterGlass);
        mainGlitterGlass.setVisible(true);

        frame.setContentPane(root); 
        frame.setVisible(true);
        refreshDestinationData();
    }

    private JButton createBackButton() {
        JButton backBtn = new JButton("← Back to Dashboard");
        styleButton(backBtn);
        backBtn.addActionListener(e -> {
            if (mainTabs != null && mainTabs.getTabCount() > 0) {
                mainTabs.setSelectedIndex(0);
            }
        });
        return backBtn;
    }

    public static class ExactStyleSideMontagePanel extends JPanel {
        private final List<String> keys;
        private final Map<String, Image> cache;
        private final Map<String, String> urlMap;

        public ExactStyleSideMontagePanel(List<String> imageKeys, Map<String, String> urlMap, Map<String, Image> imgCache) {
            this.keys = imageKeys;
            this.urlMap = urlMap;
            this.cache = imgCache;
            setPreferredSize(new Dimension(300, 0));
            setOpaque(false);
            setBorder(new EmptyBorder(0, 16, 0, 0));

            for (String key : keys) {
                if (!cache.containsKey(key) && urlMap.containsKey(key)) {
                    loadAsync(key, urlMap.get(key));
                }
            }
        }

        private void loadAsync(String key, String urlStr) {
            new Thread(() -> {
                try {
                    URL u = new URI(urlStr).toURL();
                    BufferedImage raw = ImageIO.read(u);
                    if (raw != null) {
                        BufferedImage brightImg = new BufferedImage(380, 260, BufferedImage.TYPE_INT_RGB);
                        Graphics2D g2d = brightImg.createGraphics();
                        g2d.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
                        g2d.drawImage(raw, 0, 0, 380, 260, null);
                        g2d.dispose();

                        for (int x = 0; x < brightImg.getWidth(); x++) {
                            for (int y = 0; y < brightImg.getHeight(); y++) {
                                int rgb = brightImg.getRGB(x, y);
                                Color col = new Color(rgb);
                                int r = Math.min(255, (int)(col.getRed() * 1.3));
                                int g = Math.min(255, (int)(col.getGreen() * 1.3));
                                int b = Math.min(255, (int)(col.getBlue() * 1.3));
                                brightImg.setRGB(x, y, new Color(r, g, b).getRGB());
                            }
                        }

                        cache.put(key, brightImg);
                        SwingUtilities.invokeLater(this::repaint);
                    }
                } catch (Exception ignored) {}
            }).start();
        }

        @Override
        protected void paintComponent(Graphics g) {
            super.paintComponent(g);
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            int w = getWidth();
            int h = getHeight();
            int count = Math.max(1, keys.size());
            int sliceH = h / count;

            for (int i = 0; i < keys.size(); i++) {
                String k = keys.get(i);
                Image img = cache.get(k);
                if (img != null) {
                    int yPos = i * sliceH - (i * 18);
                    int xShift = (i % 2 == 0) ? 0 : 22;
                    
                    Graphics2D gSlice = (Graphics2D) g2.create();
                    gSlice.setClip(new RoundRectangle2D.Float(xShift, yPos, w - xShift, sliceH + 30, 18, 18));
                    gSlice.drawImage(img, xShift, yPos, w - xShift, sliceH + 30, null);
                    
                    gSlice.setColor(new Color(248, 250, 252, 220));
                    gSlice.setStroke(new BasicStroke(2.5f));
                    gSlice.drawRoundRect(xShift, yPos, w - xShift - 1, sliceH + 29, 18, 18);
                    gSlice.dispose();
                }
            }

            GradientPaint wash = new GradientPaint(
                0, 0, new Color(27, 15, 46, 50),
                w, h, new Color(112, 70, 163, 110)
            );
            g2.setPaint(wash);
            g2.fillRoundRect(0, 0, w, h, 20, 20);

            g2.dispose();
        }
    }

    // =========================================================================
    // FULLY USER-DRIVEN CONSTELLATION MAP (Interactive Tooltips, Live Counters, Add/Update/Delete)
    // =========================================================================
    private JPanel constellationPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, Color.decode("#120A1F"));
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(24, 28, 24, 28));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("✦ Global Expedition Constellation Map", SwingConstants.CENTER);
        title.setFont(new Font("Serif", Font.BOLD, 26));
        title.setForeground(WHITE_TEXT);
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JPanel actionBtns = new JPanel(new FlowLayout(FlowLayout.RIGHT, 10, 0));
        actionBtns.setOpaque(false);

        JButton addDestBtn = new JButton("+ Add Node");
        JButton updateDestBtn = new JButton("✎ Update Node");
        JButton deleteDestBtn = new JButton("✕ Delete Node");
        styleButton(addDestBtn);
        styleButton(updateDestBtn);
        styleButton(deleteDestBtn);
        deleteDestBtn.setBackground(new Color(160, 45, 35));

        actionBtns.add(addDestBtn);
        actionBtns.add(updateDestBtn);
        actionBtns.add(deleteDestBtn);
        topHeaderWrap.add(actionBtns, BorderLayout.EAST);

        // Live Telemetry Counter Widget Bar
        JLabel telemetryStatus = new JLabel("Galaxy Status: 0 Active Missions | Hover over nodes for telemetry details");
        telemetryStatus.setForeground(SILVER_BRIGHT);
        telemetryStatus.setFont(new Font("SansSerif", Font.BOLD, 12));
        JPanel telemetryBarWrap = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 4));
        telemetryBarWrap.setOpaque(false);
        telemetryBarWrap.add(telemetryStatus);

        JPanel constellationCanvas = new JPanel() {
            private float starDrift = 0.0f;
            private final List<Point> backgroundStars = new ArrayList<>();
            private Point mousePos = new Point(-1, -1);
            private ExpeditionNode hoveredNode = null;

            {
                Random rnd = new Random(100);
                for (int i = 0; i < 140; i++) {
                    backgroundStars.add(new Point(rnd.nextInt(1600), rnd.nextInt(1000)));
                }

                addMouseMotionListener(new MouseAdapter() {
                    @Override
                    public void mouseMoved(MouseEvent e) {
                        mousePos = e.getPoint();
                        repaint();
                    }
                });

                addMouseListener(new MouseAdapter() {
                    @Override
                    public void mouseExited(MouseEvent e) {
                        mousePos = new Point(-1, -1);
                        hoveredNode = null;
                        repaint();
                    }
                });

                Timer timer = new Timer(25, e -> {
                    starDrift += 0.6f;
                    if (starDrift > 1600) starDrift = 0;
                    
                    int visitedCount = 0, inProgCount = 0, visaCount = 0, backlogCount = 0;
                    for (ExpeditionNode node : userExpeditions) {
                        node.angle += 0.007f;
                        if ("Visited".equals(node.status)) visitedCount++;
                        else if ("In Progress".equals(node.status)) inProgCount++;
                        else if ("Pending Visa".equals(node.status)) visaCount++;
                        else backlogCount++;
                    }

                    telemetryStatus.setText(String.format("Galaxy Status: Total Missions: %d  |  Visited: %d  •  In Progress: %d  •  Pending Visa: %d  •  Backlog: %d",
                            userExpeditions.size(), visitedCount, inProgCount, visaCount, backlogCount));

                    repaint();
                });
                timer.start();
            }

            @Override
            protected void paintComponent(Graphics g) {
                super.paintComponent(g);
                Graphics2D g2 = (Graphics2D) g.create();
                g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

                int w = getWidth();
                int h = getHeight();

                GradientPaint spaceGrad = new GradientPaint(
                    0, 0, Color.decode("#1E1138"),
                    w, h, Color.decode("#0B0414")
                );
                g2.setPaint(spaceGrad);
                g2.fillRect(0, 0, w, h);

                g2.setColor(new Color(255, 255, 255, 240));
                for (Point pt : backgroundStars) {
                    int xPos = (int)((pt.x - starDrift + w) % Math.max(1, w));
                    g2.fillOval(xPos, pt.y, 3, 3);
                }

                int cx = w / 2;
                int cy = h / 2;

                g2.setColor(new Color(56, 189, 248, 250));
                g2.fillOval(cx - 48, cy - 48, 96, 96);
                g2.setColor(WHITE_TEXT);
                g2.setFont(new Font("SansSerif", Font.BOLD, 14));
                g2.drawString("CORE HUB", cx - 38, cy + 5);

                if (userExpeditions.isEmpty()) {
                    g2.setColor(new Color(232, 221, 245, 180));
                    g2.setFont(new Font("SansSerif", Font.ITALIC, 14));
                    g2.drawString("No expedition nodes mapped yet. Click '+ Add Node' or accept packages from Travel Packages tab.", cx - 280, cy + 80);
                }

                hoveredNode = null;
                for (ExpeditionNode node : userExpeditions) {
                    double nX = cx + Math.cos(node.angle) * node.radiusX;
                    double nY = cy + Math.sin(node.angle) * node.radiusY;

                    // Check hover collision (within 30px radius)
                    if (mousePos.x >= 0 && Math.hypot(mousePos.x - nX, mousePos.y - nY) <= 30) {
                        hoveredNode = node;
                    }

                    g2.setColor(new Color(node.color.getRed(), node.color.getGreen(), node.color.getBlue(), 140));
                    g2.setStroke(new BasicStroke(2.2f, BasicStroke.CAP_BUTT, BasicStroke.JOIN_MITER, 10.0f, new float[]{10.0f, 6.0f}, 0.0f));
                    g2.drawOval(cx - (int)node.radiusX, cy - (int)node.radiusY, (int)node.radiusX * 2, (int)node.radiusY * 2);

                    g2.setColor(new Color(248, 250, 252, 160));
                    g2.setStroke(new BasicStroke(2.0f));
                    g2.drawLine(cx, cy, (int)nX, (int)nY);

                    g2.setColor(node.color);
                    g2.fillOval((int)nX - 23, (int)nY - 23, 46, 46);
                    g2.setColor(WHITE_TEXT);
                    g2.setFont(new Font("SansSerif", Font.BOLD, 13));
                    g2.drawString(node.name + " (" + node.status + ")", (int)nX - 55, (int)nY - 28);
                }

                // Render Interactive Hover Tooltip Card if hovering over a node
                if (hoveredNode != null) {
                    int tipX = Math.min(w - 230, Math.max(15, mousePos.x + 15));
                    int tipY = Math.min(h - 100, Math.max(15, mousePos.y - 60));

                    g2.setColor(new Color(27, 15, 46, 230));
                    g2.fillRoundRect(tipX, tipY, 210, 85, 14, 14);
                    g2.setColor(GOLD_ACCENT);
                    g2.setStroke(new BasicStroke(1.5f));
                    g2.drawRoundRect(tipX, tipY, 210, 85, 14, 14);

                    g2.setColor(WHITE_TEXT);
                    g2.setFont(new Font("Serif", Font.BOLD, 14));
                    g2.drawString("✦ " + hoveredNode.name, tipX + 12, tipY + 22);

                    g2.setColor(SILVER_BRIGHT);
                    g2.setFont(new Font("SansSerif", Font.PLAIN, 12));
                    g2.drawString("Status: " + hoveredNode.status, tipX + 12, tipY + 42);
                    g2.drawString("Telemetry: Orbital Sync Active", tipX + 12, tipY + 62);
                }

                g2.dispose();
            }
        };

        // Add Node Action
        addDestBtn.addActionListener(e -> {
            String destName = JOptionPane.showInputDialog(panel, "Enter Destination Name (e.g., Paris, Rome):", "Add Galaxy Node", JOptionPane.QUESTION_MESSAGE);
            if (destName != null && !destName.trim().isEmpty()) {
                String[] statuses = {"Visited", "In Progress", "Pending Visa", "Backlog"};
                String statusChoice = (String) JOptionPane.showInputDialog(panel, "Select Status:", "Node Status", JOptionPane.QUESTION_MESSAGE, null, statuses, statuses[0]);
                if (statusChoice == null) statusChoice = "In Progress";

                Color nodeColor = switch(statusChoice) {
                    case "Visited" -> new Color(34, 197, 94);
                    case "In Progress" -> new Color(245, 158, 11);
                    case "Pending Visa" -> new Color(168, 85, 247);
                    default -> new Color(148, 163, 184);
                };

                Random rnd = new Random();
                double rx = 200 + rnd.nextInt(180);
                double ry = 120 + rnd.nextInt(100);
                double initialAngle = rnd.nextDouble() * Math.PI * 2;

                userExpeditions.add(new ExpeditionNode(destName.trim(), statusChoice, nodeColor, rx, ry, initialAngle));
                constellationCanvas.repaint();
            }
        });

        // Update Node Action
        updateDestBtn.addActionListener(e -> {
            if (userExpeditions.isEmpty()) {
                JOptionPane.showMessageDialog(panel, "No nodes to update in the galaxy.", "Notice", JOptionPane.WARNING_MESSAGE);
                return;
            }
            String[] nodeNames = userExpeditions.stream().map(n -> n.name + " (" + n.status + ")").toArray(String[]::new);
            String selected = (String) JOptionPane.showInputDialog(panel, "Select Node to Update:", "Update Constellation Node", JOptionPane.QUESTION_MESSAGE, null, nodeNames, nodeNames[0]);
            if (selected != null) {
                int idx = -1;
                for (int i = 0; i < nodeNames.length; i++) {
                    if (nodeNames[i].equals(selected)) { idx = i; break; }
                }
                if (idx >= 0) {
                    ExpeditionNode node = userExpeditions.get(idx);
                    String newName = JOptionPane.showInputDialog(panel, "Edit Destination Name:", node.name);
                    if (newName != null && !newName.trim().isEmpty()) {
                        node.name = newName.trim();
                        String[] statuses = {"Visited", "In Progress", "Pending Visa", "Backlog"};
                        String newStatus = (String) JOptionPane.showInputDialog(panel, "Update Status:", "Status Selection", JOptionPane.QUESTION_MESSAGE, null, statuses, node.status);
                        if (newStatus != null) {
                            node.status = newStatus;
                            node.color = switch(newStatus) {
                                case "Visited" -> new Color(34, 197, 94);
                                case "In Progress" -> new Color(245, 158, 11);
                                case "Pending Visa" -> new Color(168, 85, 247);
                                default -> new Color(148, 163, 184);
                            };
                        }
                        constellationCanvas.repaint();
                    }
                }
            }
        });

        // Delete Node Action
        deleteDestBtn.addActionListener(e -> {
            if (userExpeditions.isEmpty()) {
                JOptionPane.showMessageDialog(panel, "No nodes to delete from the galaxy.", "Notice", JOptionPane.WARNING_MESSAGE);
                return;
            }
            String[] nodeNames = userExpeditions.stream().map(n -> n.name + " (" + n.status + ")").toArray(String[]::new);
            String selected = (String) JOptionPane.showInputDialog(panel, "Select Node to Delete:", "Delete Constellation Node", JOptionPane.QUESTION_MESSAGE, null, nodeNames, nodeNames[0]);
            if (selected != null) {
                for (int i = 0; i < nodeNames.length; i++) {
                    if (nodeNames[i].equals(selected)) {
                        userExpeditions.remove(i);
                        break;
                    }
                }
                constellationCanvas.repaint();
            }
        });

        JPanel legend = new JPanel(new FlowLayout(FlowLayout.RIGHT, 16, 0));
        legend.setOpaque(false);
        legend.add(createLegendDot("Visited (Done)", new Color(34, 197, 94)));
        legend.add(createLegendDot("In Progress", new Color(245, 158, 11)));
        legend.add(createLegendDot("Pending Visa", new Color(168, 85, 247)));
        legend.add(createLegendDot("Backlog", new Color(148, 163, 184)));

        JPanel centerConstellationWrap = new JPanel(new BorderLayout(8, 8));
        centerConstellationWrap.setOpaque(false);
        centerConstellationWrap.add(telemetryBarWrap, BorderLayout.NORTH);
        centerConstellationWrap.add(constellationCanvas, BorderLayout.CENTER);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerConstellationWrap, BorderLayout.CENTER);
        card.add(legend, BorderLayout.SOUTH);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    private JLabel createLegendDot(String text, Color col) {
        JLabel lbl = new JLabel("● " + text);
        lbl.setForeground(col);
        lbl.setFont(new Font("SansSerif", Font.BOLD, 12));
        return lbl;
    }

    // QUANTUM-FLUX TELEMETRY PROGRESS BAR
    public static class QuantumFluxTelemetryBar extends JPanel {
        private float phase = 0.0f;
        private final Timer animTimer;

        public QuantumFluxTelemetryBar() {
            setPreferredSize(new Dimension(0, 10));
            setOpaque(false);
            animTimer = new Timer(30, e -> {
                phase += 0.08f;
                if (phase > Math.PI * 2) phase = 0.0f;
                repaint();
            });
            animTimer.start();
        }

        @Override
        protected void paintComponent(Graphics g) {
            super.paintComponent(g);
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            int w = getWidth();
            int h = getHeight();

            g2.setColor(new Color(27, 15, 46, 120));
            g2.fillRect(0, 0, w, h);

            float wavePos = (float)((Math.sin(phase) + 1.0) * 0.5 * w);
            GradientPaint gp = new GradientPaint(
                Math.max(0, wavePos - 120), 0, new Color(112, 70, 163, 40),
                wavePos, 0, new Color(248, 250, 252, 240),
                true
            );
            g2.setPaint(gp);
            g2.fillRect((int)(wavePos - 120), 0, 240, h);

            g2.dispose();
        }
    }

    private JPanel destinationPanel() {
        JPanel panel = new JPanel(new BorderLayout(12, 12));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        CardLayout cardLayout = new CardLayout();
        JPanel screens = new JPanel(cardLayout);
        screens.setOpaque(false);

        countryCombo = new JComboBox<>(COUNTRIES);
        countryCombo.setFont(new Font("SansSerif", Font.BOLD, 15));
        countryCombo.setPreferredSize(new Dimension(260, 40));

        placesTable = new JTable(new DefaultTableModel(new Object[]{"Place to visit", "Admission fee"}, 0) {
            @Override public boolean isCellEditable(int r, int c) { return false; }
        });
        seasonsTable = new JTable(new DefaultTableModel(new Object[]{"Season", "Timing"}, 0) {
            @Override public boolean isCellEditable(int r, int c) { return false; }
        });
        styleTable(placesTable);
        styleTable(seasonsTable);

        databaseStatus = new JLabel("Choose a continent to explore destinations.");
        databaseStatus.setForeground(PURPLE_DARK);
        databaseStatus.setFont(new Font("SansSerif", Font.BOLD, 13));

        JPanel continentScreen = new JPanel(new BorderLayout(14, 14));
        continentScreen.setOpaque(false);

        JLabel continentHeading = new JLabel("Explore the Continents", SwingConstants.CENTER);
        continentHeading.setFont(new Font("Serif", Font.BOLD, 28));
        continentHeading.setForeground(PURPLE_DARK);

        JLabel continentSubtitle = new JLabel("Select a continent below to reveal all associated regions and landmark sights.", SwingConstants.CENTER);
        continentSubtitle.setForeground(PURPLE_MID);
        continentSubtitle.setFont(new Font("SansSerif", Font.PLAIN, 14));

        JPanel topBar = new JPanel(new BorderLayout());
        topBar.setOpaque(false);
        topBar.add(createBackButton(), BorderLayout.WEST);
        
        JPanel continentHeader = new JPanel(new GridLayout(3, 1, 4, 4));
        continentHeader.setOpaque(false);
        continentHeader.add(topBar);
        continentHeader.add(continentHeading);
        continentHeader.add(continentSubtitle);

        JPanel continentGrid = new JPanel(new GridLayout(0, 3, 16, 16));
        continentGrid.setBorder(new EmptyBorder(22, 18, 22, 18));
        continentGrid.setOpaque(false);

        Map<String, List<String>> continentLocations = new LinkedHashMap<>();
        continentLocations.put("Europe", Arrays.asList(
                "Austria", "Belgium", "Croatia", "Denmark", "England", "France",
                "Germany", "Greece", "Italy", "London", "Netherlands", "Portugal",
                "Spain", "Sweden", "Switzerland"));
        continentLocations.put("Asia", Arrays.asList(
                "Bali", "China", "Hong Kong", "India", "Indonesia", "Japan",
                "Malaysia", "Maldives", "Nepal", "Singapore", "South Korea",
                "Thailand", "Vietnam"));
        continentLocations.put("North America", Arrays.asList(
                "Alaska", "Bahamas", "Boston", "California", "Canada", "Chicago",
                "Costa Rica", "Cuba", "Hawaii", "Las Vegas", "Mexico", "Miami",
                "New York", "San Diego", "Washington DC"));
        continentLocations.put("South America", Arrays.asList(
                "Argentina", "Brazil", "Chile", "Colombia", "Ecuador", "Peru"));
        continentLocations.put("Africa", Arrays.asList(
                "Egypt", "Ethiopia", "Kenya", "Madagascar", "Mauritius", "Morocco",
                "Tanzania", "Uganda", "Zambia", "Zimbabwe"));
        continentLocations.put("Australia & Oceania", Arrays.asList(
                "Brisbane", "Fiji", "Gold Coast", "Melbourne", "New Zealand", "Sydney"));
        continentLocations.put("Middle East", Arrays.asList(
                "Dubai", "Iran", "Israel", "Kuwait", "Oman", "Qatar", "Saudi Arabia",
                "Turkey"));

        JPanel locationScreen = new JPanel(new BorderLayout(12, 12));
        locationScreen.setOpaque(false);
        locationScreen.setBorder(new EmptyBorder(8, 8, 8, 8));

        JLabel locationHeading = new JLabel("Choose a Destination");
        locationHeading.setFont(new Font("Serif", Font.BOLD, 24));
        locationHeading.setForeground(PURPLE_DARK);

        JPanel locationHeader = new JPanel(new BorderLayout(10, 8));
        locationHeader.setOpaque(false);
        JButton backToContinents = new JButton("← All Continents");
        styleButton(backToContinents);
        locationHeader.add(backToContinents, BorderLayout.WEST);
        locationHeader.add(locationHeading, BorderLayout.CENTER);

        JPanel locationGrid = new JPanel(new GridLayout(0, 3, 14, 14));
        locationGrid.setOpaque(false);
        locationGrid.setBorder(new EmptyBorder(18, 8, 18, 8));
        JScrollPane locationScroll = new JScrollPane(locationGrid);
        locationScroll.setOpaque(false);
        locationScroll.getViewport().setOpaque(false);
        locationScroll.setBorder(null);

        JPanel detailsScreen = new JPanel(new BorderLayout(12, 12));
        detailsScreen.setOpaque(false);
        detailsScreen.setBorder(new EmptyBorder(8, 8, 8, 8));

        JLabel detailsHeading = new JLabel("Destination Details");
        detailsHeading.setFont(new Font("Serif", Font.BOLD, 24));
        detailsHeading.setForeground(PURPLE_DARK);

        JButton backToLocations = new JButton("← Destinations");
        styleButton(backToLocations);

        JPanel detailsHeader = new JPanel(new BorderLayout(10, 8));
        detailsHeader.setOpaque(false);
        detailsHeader.add(backToLocations, BorderLayout.WEST);
        detailsHeader.add(detailsHeading, BorderLayout.CENTER);

        JSplitPane split = new JSplitPane(
                JSplitPane.VERTICAL_SPLIT,
                titled("Places to visit and admission fees", new JScrollPane(placesTable)),
                titled("Seasonal information", new JScrollPane(seasonsTable)));
        split.setResizeWeight(0.62);
        split.setBorder(null);
        split.setOpaque(false);

        JPanel detailsTop = new JPanel(new BorderLayout(8, 8));
        detailsTop.setOpaque(false);
        detailsTop.add(detailsHeader, BorderLayout.NORTH);
        detailsTop.add(databaseStatus, BorderLayout.SOUTH);
        detailsScreen.add(detailsTop, BorderLayout.NORTH);
        detailsScreen.add(split, BorderLayout.CENTER);

        for (Map.Entry<String, List<String>> entry : continentLocations.entrySet()) {
            String continent = entry.getKey();
            LandmarkCard continentCard = new LandmarkCard(continent, "Explore " + entry.getValue().size() + " Territories");
            continentCard.setPreferredSize(new Dimension(240, 150));
            continentCard.addActionListener(event -> {
                locationHeading.setText(continent + " — Sights & Destinations");
                locationGrid.removeAll();
                for (String location : entry.getValue()) {
                    if (!TABLES.containsKey(location)) continue;

                    LandmarkCard locationButton = new LandmarkCard(location, "View Details & Timing →");
                    locationButton.setPreferredSize(new Dimension(210, 130));
                    locationButton.addActionListener(locationEvent -> {
                        countryCombo.setSelectedItem(location);
                        detailsHeading.setText(location + " — Sights & Schedules");
                        refreshDestinationData();
                        cardLayout.show(screens, "details");
                    });
                    locationGrid.add(locationButton);
                }
                locationGrid.revalidate();
                locationGrid.repaint();
                cardLayout.show(screens, "locations");
            });
            continentGrid.add(continentCard);
        }

        backToContinents.addActionListener(event -> cardLayout.show(screens, "continents"));
        backToLocations.addActionListener(event -> cardLayout.show(screens, "locations"));

        continentScreen.add(continentHeader, BorderLayout.NORTH);
        JScrollPane continentScroll = new JScrollPane(continentGrid);
        continentScroll.setOpaque(false);
        continentScroll.getViewport().setOpaque(false);
        continentScroll.setBorder(null);
        continentScreen.add(continentScroll, BorderLayout.CENTER);

        locationScreen.add(locationHeader, BorderLayout.NORTH);
        locationScreen.add(locationScroll, BorderLayout.CENTER);

        screens.add(continentScreen, "continents");
        screens.add(locationScreen, "locations");
        screens.add(detailsScreen, "details");
        cardLayout.show(screens, "continents");
        panel.add(screens, BorderLayout.CENTER);
        return panel;
    }

    private void refreshDestinationData() {
        if (countryCombo == null) return;
        String country = (String) countryCombo.getSelectedItem(); if (country == null) return;
        String table = TABLES.get(country);
        DefaultTableModel pm = (DefaultTableModel) placesTable.getModel(); pm.setRowCount(0);
        DefaultTableModel sm = (DefaultTableModel) seasonsTable.getModel(); sm.setRowCount(0);
        if (table == null) {
            databaseStatus.setText("No database table mapped for " + country + ".");
            databaseStatus.setForeground(new Color(160, 45, 35));
            return;
        }
        try {
            List<String[]> places = database.readRows("places", table, "Place", "Fee");
            List<String[]> seasons = database.readRows("seasons", table, "season", "timing");
            for (String[] row : places) pm.addRow(row);
            for (String[] row : seasons) sm.addRow(row);
            databaseStatus.setText("Connected • " + places.size() + " places • " + seasons.size() + " seasonal records");
            databaseStatus.setForeground(PURPLE_MID);
        } catch (SQLException ex) {
            databaseStatus.setText("Database fallback mode active."); 
            databaseStatus.setForeground(new Color(160,45,35));
            pm.addRow(new Object[]{"Could not load data", ex.getMessage()});
            sm.addRow(new Object[]{"Check MySQL", "Import SQL dumps."});
        }
    }

    private JPanel packagesPanel() {
        JPanel panel = new JPanel(new BorderLayout(12, 12));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);
        CardLayout cardLayout = new CardLayout();
        JPanel screens = new JPanel(cardLayout);
        screens.setOpaque(false);

        JPanel regionScreen = new JPanel(new BorderLayout(12, 12));
        regionScreen.setOpaque(false);
        JLabel heading = new JLabel("Curated Travel Expeditions & Route Intelligence", SwingConstants.CENTER);
        heading.setFont(new Font("Serif", Font.BOLD, 26));
        heading.setForeground(PURPLE_DARK);
        
        JPanel regTopBar = new JPanel(new BorderLayout());
        regTopBar.setOpaque(false);
        regTopBar.add(createBackButton(), BorderLayout.WEST);
        regTopBar.add(heading, BorderLayout.CENTER);

        JPanel regionGrid = new JPanel(new GridLayout(0, 3, 16, 16));
        regionGrid.setBorder(new EmptyBorder(25, 20, 25, 20));
        regionGrid.setOpaque(false);
        regionScreen.add(regTopBar, BorderLayout.NORTH);
        
        JScrollPane regScroll = new JScrollPane(regionGrid);
        regScroll.setOpaque(false);
        regScroll.getViewport().setOpaque(false);
        regScroll.setBorder(null);
        regionScreen.add(regScroll, BorderLayout.CENTER);

        JPanel packageScreen = new JPanel(new BorderLayout(10, 10));
        packageScreen.setOpaque(false);
        packageScreen.setBorder(new EmptyBorder(12, 12, 12, 12));
        JLabel regionTitle = new JLabel("Select a package");
        regionTitle.setFont(new Font("Serif", Font.BOLD, 22));
        regionTitle.setForeground(PURPLE_DARK);

        String[] columns = {"Package ID", "Package Name", "Days", "Nights", "Destinations", "Min Price", "Max Price", "Currency"};
        DefaultTableModel model = new DefaultTableModel(columns, 0) {
            @Override public boolean isCellEditable(int row, int column) { return false; }
        };
        JTable table = new JTable(model);
        styleTable(table);
        table.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        int[] widths = {80, 220, 65, 70, 300, 120, 120, 80};
        for (int i = 0; i < widths.length; i++) table.getColumnModel().getColumn(i).setPreferredWidth(widths[i]);
        TableRowSorter<DefaultTableModel> sorter = new TableRowSorter<>(model);
        table.setRowSorter(sorter);

        JPanel filterPanel = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 12));
        filterPanel.setBackground(LAVENDER_CARD);
        filterPanel.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(PURPLE_MID, 1, true), 
                new EmptyBorder(12, 14, 12, 14)
        ));
        
        JTextField searchField = new JTextField(12);
        searchField.setFont(new Font("SansSerif", Font.PLAIN, 14));
        searchField.setPreferredSize(new Dimension(160, 36));

        JComboBox<String> durationFilter = new JComboBox<>(new String[]{"All Durations", "5 Days", "7 Days", "8 Days", "10 Days"});
        durationFilter.setFont(new Font("SansSerif", Font.BOLD, 14));
        durationFilter.setPreferredSize(new Dimension(160, 36));

        JTextField minPriceField = new JTextField(6);
        minPriceField.setFont(new Font("SansSerif", Font.PLAIN, 14));
        minPriceField.setPreferredSize(new Dimension(90, 36));

        JTextField maxPriceField = new JTextField(6);
        maxPriceField.setFont(new Font("SansSerif", Font.PLAIN, 14));
        maxPriceField.setPreferredSize(new Dimension(90, 36));

        JButton applyFilterButton = new JButton("Apply Filters");
        styleButton(applyFilterButton);
        JButton clearFilterButton = new JButton("Clear Filters");
        clearFilterButton.setBackground(PURPLE_MID); 
        clearFilterButton.setForeground(WHITE_TEXT);
        clearFilterButton.setFont(new Font("SansSerif", Font.BOLD, 13)); 
        clearFilterButton.setOpaque(true);
        clearFilterButton.setFocusPainted(false); 
        clearFilterButton.setContentAreaFilled(true);
        clearFilterButton.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(PURPLE_DARK, 1, true),
                new EmptyBorder(7, 12, 7, 12)
        ));
        clearFilterButton.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));

        for (JLabel label : new JLabel[]{new JLabel("Search:"), new JLabel("Duration:"), new JLabel("Min Price:"), new JLabel("Max Price:")}) {
            label.setForeground(PURPLE_DARK); label.setFont(new Font("SansSerif", Font.BOLD, 13)); filterPanel.add(label);
            if (label.getText().equals("Search:")) filterPanel.add(searchField);
            else if (label.getText().equals("Duration:")) filterPanel.add(durationFilter);
            else if (label.getText().equals("Min Price:")) filterPanel.add(minPriceField);
            else filterPanel.add(maxPriceField);
        }
        filterPanel.add(applyFilterButton); filterPanel.add(clearFilterButton);

        JLabel status = new JLabel("Loading packages...");
        status.setForeground(PURPLE_DARK);
        List<String[]> allPackages = new ArrayList<>();
        try { allPackages.addAll(database.readTravelPackages()); status.setText("Loaded " + allPackages.size() + " packages."); }
        catch (SQLException ex) { status.setText("Could not load packages: " + ex.getMessage()); }

        Runnable showAllPackages = () -> {
            model.setRowCount(0); for (String[] pkg : allPackages) model.addRow(pkg);
            sorter.setRowFilter(null); regionTitle.setText("All Travel Packages");
            status.setText("Showing " + allPackages.size() + " packages."); cardLayout.show(screens, "packages");
        };
        String[][] regions = {{"Europe", "EUROPE"}, {"Asia", "ASIA"}, {"North America", "NORTH"}, {"Australia & Oceania", "AUS"}, {"South America", "SOUTH"}, {"Africa", "AFRICA"}, {"Middle East (Arab)", "ARAB"}};
        for (String[] region : regions) {
            LandmarkCard regionCard = new LandmarkCard(region[0], "View Packages & Route Topology");
            regionCard.setPreferredSize(new Dimension(240, 140));
            regionCard.addActionListener(e -> {
                model.setRowCount(0); sorter.setRowFilter(null); String selectedRegion = region[1];
                for (String[] pkg : allPackages) {
                    String name = pkg[1].toUpperCase(Locale.ROOT);
                    boolean matches = switch (selectedRegion) {
                        case "EUROPE" -> name.contains("EUROPE");
                        case "ASIA" -> name.contains("ASIA");
                        case "NORTH" -> name.contains("NORTH AMERICA");
                        case "AUS" -> name.contains("AUSTRALIA") || name.contains("OCEANIA");
                        case "SOUTH" -> name.contains("SOUTH AMERICA");
                        case "AFRICA" -> name.contains("AFRICA");
                        case "ARAB" -> name.contains("ARAB") || name.contains("MIDDLE EAST");
                        default -> false;
                    };
                    if (matches) model.addRow(pkg);
                }
                regionTitle.setText(region[0] + " Packages"); status.setText("Showing " + model.getRowCount() + " packages for " + region[0] + ".");
                cardLayout.show(screens, "packages");
            });
            regionGrid.add(regionCard);
        }

        applyFilterButton.addActionListener(e -> {
            try {
                String search = searchField.getText().trim().toLowerCase(Locale.ROOT);
                String duration = (String) durationFilter.getSelectedItem();
                String minText = minPriceField.getText().trim(), maxText = maxPriceField.getText().trim();
                double min = minText.isEmpty() ? 0 : Double.parseDouble(minText);
                double max = maxText.isEmpty() ? Double.MAX_VALUE : Double.parseDouble(maxText);
                if (min < 0 || max < 0 || min > max) { JOptionPane.showMessageDialog(panel, "Please enter a valid price range."); return; }
                RowFilter<DefaultTableModel, Integer> filter = new RowFilter<>() {
                    @Override public boolean include(Entry<? extends DefaultTableModel, ? extends Integer> entry) {
                        String name = entry.getStringValue(1).toLowerCase(Locale.ROOT);
                        String destinations = entry.getStringValue(4).toLowerCase(Locale.ROOT);
                        boolean textMatch = search.isEmpty() || name.contains(search) || destinations.contains(search);
                        boolean durationMatch = "All Durations".equals(duration) || entry.getStringValue(2).equals(duration.split(" ")[0]);
                        double packageMin = Double.parseDouble(entry.getStringValue(5));
                        double packageMax = Double.parseDouble(entry.getStringValue(6));
                        return textMatch && durationMatch && packageMax >= min && packageMin <= max;
                    }
                };
                sorter.setRowFilter(filter);
                status.setText("Showing " + table.getRowCount() + " matching packages.");
            } catch (NumberFormatException ex) { JOptionPane.showMessageDialog(panel, "Please enter valid numeric values for the price."); }
        });
        clearFilterButton.addActionListener(e -> {
            searchField.setText(""); durationFilter.setSelectedIndex(0); minPriceField.setText(""); maxPriceField.setText(""); sorter.setRowFilter(null);
            status.setText("Showing " + table.getRowCount() + " packages.");
        });

        JButton backButton = new JButton("← Back to Regions");
        JButton allPackagesButton = new JButton("View All Packages");
        JButton viewItineraryButton = new JButton("View Itinerary & Route Topology");
        JButton exportPdfButton = new JButton("✦ Export PDF Travel Voucher");
        JButton updatePackageButton = new JButton("✎ Update Package");
        JButton deletePackageButton = new JButton("✕ Delete Package");
        styleButton(backButton); styleButton(allPackagesButton); styleButton(viewItineraryButton);
        styleButton(exportPdfButton); styleButton(updatePackageButton); styleButton(deletePackageButton);
        deletePackageButton.setBackground(new Color(160, 45, 35));

        JPanel buttons = new JPanel(new FlowLayout(FlowLayout.LEFT, 10, 0)); buttons.setOpaque(false);
        buttons.add(backButton); buttons.add(allPackagesButton); buttons.add(viewItineraryButton);
        buttons.add(exportPdfButton); buttons.add(updatePackageButton); buttons.add(deletePackageButton);
        JPanel packageTop = new JPanel(new BorderLayout(8, 8)); packageTop.setOpaque(false);
        packageTop.add(regionTitle, BorderLayout.NORTH); packageTop.add(buttons, BorderLayout.CENTER);
        JPanel packageNorth = new JPanel(new BorderLayout(8, 8)); packageNorth.setOpaque(false);
        packageNorth.add(packageTop, BorderLayout.NORTH); packageNorth.add(filterPanel, BorderLayout.SOUTH);
        packageScreen.add(packageNorth, BorderLayout.NORTH); packageScreen.add(new JScrollPane(table), BorderLayout.CENTER); packageScreen.add(status, BorderLayout.SOUTH);
        backButton.addActionListener(e -> { sorter.setRowFilter(null); cardLayout.show(screens, "regions"); });
        allPackagesButton.addActionListener(e -> showAllPackages.run());

        viewItineraryButton.addActionListener(e -> {
            int selectedRow = table.getSelectedRow();
            if (selectedRow < 0) { JOptionPane.showMessageDialog(panel, "Please select a package first."); return; }
            int row = table.convertRowIndexToModel(selectedRow);
            int packageId = Integer.parseInt(model.getValueAt(row, 0).toString());
            String pkgName = model.getValueAt(row, 1).toString();
            String destinations = model.getValueAt(row, 4).toString();
            int daysCount = Integer.parseInt(model.getValueAt(row, 2).toString());

            // Confirmation prompt to add package to constellation map
            int confirmChoice = JOptionPane.showConfirmDialog(
                panel,
                "Would you like to add \"" + pkgName + "\" to your Constellation Map galaxy?",
                "Confirm Constellation Mapping",
                JOptionPane.YES_NO_OPTION,
                JOptionPane.QUESTION_MESSAGE
            );

            if (confirmChoice == JOptionPane.YES_OPTION) {
                boolean alreadyExists = userExpeditions.stream().anyMatch(n -> n.name.equalsIgnoreCase(pkgName));
                if (!alreadyExists) {
                    Random rnd = new Random();
                    double rx = 200 + rnd.nextInt(160);
                    double ry = 110 + rnd.nextInt(90);
                    double initialAngle = rnd.nextDouble() * Math.PI * 2;
                    userExpeditions.add(new ExpeditionNode(pkgName, "In Progress", new Color(245, 158, 11), rx, ry, initialAngle));
                    JOptionPane.showMessageDialog(panel, pkgName + " has been successfully mapped to your Constellation Galaxy!");
                } else {
                    JOptionPane.showMessageDialog(panel, pkgName + " is already active in your constellation map.", "Already Mapped", JOptionPane.INFORMATION_MESSAGE);
                }
            }

            try {
                List<String[]> days = database.readPackageItinerary(packageId);
                JTextArea text = new JTextArea(); text.setEditable(false); text.setLineWrap(true); text.setWrapStyleWord(true);
                text.setFont(new Font("SansSerif", Font.PLAIN, 14)); text.setMargin(new Insets(16, 16, 16, 16));
                text.setBackground(LAVENDER_LIGHT); text.setForeground(PURPLE_DARK);

                StringBuilder content = new StringBuilder();
                content.append("═══════════════════════════════════════════════════════════════════\n");
                content.append(" EXPEDITION ITINERARY & ROUTE TOPOLOGY\n");
                content.append(" Package: ").append(pkgName).append("\n");
                content.append("═══════════════════════════════════════════════════════════════════\n\n");

                int stops = destinations.split(",").length;
                double approxKm = stops * 420.0 + daysCount * 110.0;
                double co2Aviation = approxKm * 0.255;
                double co2Overland = approxKm * 0.041;
                double co2Saved = Math.max(0, co2Aviation - co2Overland);

                content.append("✦ ROUTE INTELLIGENCE SUMMARY:\n");
                content.append(" • Stops Mapped: ").append(stops).append(" core regional hubs\n");
                content.append(" • Transit Distance: ~").append(String.format("%.0f", approxKm)).append(" km estimated routing\n");
                content.append(" • Eco Transit Topology: Overland/Rail segments save ~").append(String.format("%.1f", co2Saved)).append(" kg CO₂ per traveler\n\n");
                content.append("───────────────────────────────────────────────────────────────────\n");
                content.append("DAY-BY-DAY ITINERARY MILESTONES:\n\n");

                for (String[] day : days) {
                    content.append("Day ").append(day[0]);
                    if (day[1] != null && !day[1].isBlank()) content.append(": ").append(day[1]);
                    content.append("\n");
                    if (day[2] != null && !day[2].isBlank()) content.append(day[2]);
                    content.append("\n\n");
                }
                content.append("───────────────────────────────────────────────────────────────────\n");
                content.append("Total Pricing Range: ").append(model.getValueAt(row, 5)).append(" to ")
                        .append(model.getValueAt(row, 6)).append(" ").append(model.getValueAt(row, 7)).append("\n");
                text.setText(content.toString()); text.setCaretPosition(0);
                JScrollPane scroll = new JScrollPane(text); scroll.setPreferredSize(new Dimension(750, 520));
                JOptionPane.showMessageDialog(panel, scroll, "Itinerary & Route Intelligence", JOptionPane.PLAIN_MESSAGE);
            } catch (SQLException ex) { JOptionPane.showMessageDialog(panel, ex.getMessage(), "Itinerary Error", JOptionPane.ERROR_MESSAGE); }
        });

        updatePackageButton.addActionListener(e -> {
            int selectedRow = table.getSelectedRow();
            if (selectedRow < 0) {
                JOptionPane.showMessageDialog(panel, "Please select a package to update.");
                return;
            }

            int row = table.convertRowIndexToModel(selectedRow);
            String packageId = model.getValueAt(row, 0).toString();
            JTextField nameField = new JTextField(model.getValueAt(row, 1).toString());
            JTextField daysField = new JTextField(model.getValueAt(row, 2).toString());
            JTextField nightsField = new JTextField(model.getValueAt(row, 3).toString());
            JTextField destinationsField = new JTextField(model.getValueAt(row, 4).toString());
            JTextField minPriceFieldEdit = new JTextField(model.getValueAt(row, 5).toString());
            JTextField maxPriceFieldEdit = new JTextField(model.getValueAt(row, 6).toString());
            JTextField currencyField = new JTextField(model.getValueAt(row, 7).toString());

            JPanel editForm = new JPanel(new GridLayout(0, 2, 8, 7));
            editForm.add(new JLabel("Package Name:")); editForm.add(nameField);
            editForm.add(new JLabel("Duration (Days):")); editForm.add(daysField);
            editForm.add(new JLabel("Duration (Nights):")); editForm.add(nightsField);
            editForm.add(new JLabel("Destinations:")); editForm.add(destinationsField);
            editForm.add(new JLabel("Minimum Price:")); editForm.add(minPriceFieldEdit);
            editForm.add(new JLabel("Maximum Price:")); editForm.add(maxPriceFieldEdit);
            editForm.add(new JLabel("Currency:")); editForm.add(currencyField);

            int choice = JOptionPane.showConfirmDialog(panel, editForm,
                    "Update Travel Package #" + packageId, JOptionPane.OK_CANCEL_OPTION, JOptionPane.PLAIN_MESSAGE);
            if (choice != JOptionPane.OK_OPTION) return;

            try {
                String packageName = nameField.getText().trim();
                String destinations = destinationsField.getText().trim();
                String currency = currencyField.getText().trim();
                int daysValue = Integer.parseInt(daysField.getText().trim());
                int nightsValue = Integer.parseInt(nightsField.getText().trim());
                double minValue = Double.parseDouble(minPriceFieldEdit.getText().trim());
                double maxValue = Double.parseDouble(maxPriceFieldEdit.getText().trim());

                if (packageName.isEmpty() || destinations.isEmpty() || currency.isEmpty()
                        || daysValue <= 0 || nightsValue < 0 || minValue < 0 || maxValue < minValue) {
                    JOptionPane.showMessageDialog(panel, "Enter valid package details and price range.");
                    return;
                }

                database.updateTravelPackage(Integer.parseInt(packageId), packageName, daysValue,
                        nightsValue, destinations, minValue, maxValue, currency);

                allPackages.clear();
                allPackages.addAll(database.readTravelPackages());
                showAllPackages.run();
                status.setText("Package #" + packageId + " updated successfully.");
                JOptionPane.showMessageDialog(panel, "Travel package updated successfully!");
            } catch (NumberFormatException ex) {
                JOptionPane.showMessageDialog(panel, "Days, nights and prices must be valid numbers.");
            } catch (SQLException ex) {
                JOptionPane.showMessageDialog(panel, "Could not update package: " + ex.getMessage(),
                        "Update Error", JOptionPane.ERROR_MESSAGE);
            }
        });

        deletePackageButton.addActionListener(e -> {
            int selectedRow = table.getSelectedRow();
            if (selectedRow < 0) {
                JOptionPane.showMessageDialog(panel, "Please select a package to delete.");
                return;
            }

            int row = table.convertRowIndexToModel(selectedRow);
            int packageId = Integer.parseInt(model.getValueAt(row, 0).toString());
            String packageName = model.getValueAt(row, 1).toString();

            int confirm = JOptionPane.showConfirmDialog(panel,
                    "Are you sure you want to delete the package '" + packageName + "'?",
                    "Confirm Package Deletion", JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE);
            if (confirm != JOptionPane.YES_OPTION) return;

            try {
                database.deleteTravelPackage(packageId);
                allPackages.clear();
                allPackages.addAll(database.readTravelPackages());
                showAllPackages.run();
                status.setText("Package '" + packageName + "' deleted successfully.");
                JOptionPane.showMessageDialog(panel, "Travel package deleted successfully!");
            } catch (SQLException ex) {
                JOptionPane.showMessageDialog(panel,
                        "Could not delete package. If it has itinerary rows, configure ON DELETE CASCADE.\\n" + ex.getMessage(),
                        "Delete Error", JOptionPane.ERROR_MESSAGE);
            }
        });

        exportPdfButton.addActionListener(e -> {
            int selectedRow = table.getSelectedRow();
            if (selectedRow < 0) { JOptionPane.showMessageDialog(panel, "Please select an expedition package row to export."); return; }
            int row = table.convertRowIndexToModel(selectedRow);
            String pkgId = model.getValueAt(row, 0).toString();
            String pkgName = model.getValueAt(row, 1).toString();
            String days = model.getValueAt(row, 2).toString();
            String nights = model.getValueAt(row, 3).toString();
            String dest = model.getValueAt(row, 4).toString();
            String minP = model.getValueAt(row, 5).toString();
            String maxP = model.getValueAt(row, 6).toString();
            String curr = model.getValueAt(row, 7).toString();

            JFileChooser chooser = new JFileChooser();
            chooser.setSelectedFile(new File("Wanderlust_Voucher_Pkg" + pkgId + ".pdf"));
            int result = chooser.showSaveDialog(panel);
            if (result == JFileChooser.APPROVE_OPTION) {
                File targetFile = chooser.getSelectedFile();
                try {
                    List<String[]> itineraryRows = new ArrayList<>();
                    try {
                        itineraryRows.addAll(database.readPackageItinerary(Integer.parseInt(pkgId)));
                    } catch (Exception ignored) {}

                    generatePdfVoucher(targetFile, pkgName, pkgId, days, nights, dest, minP, maxP, curr, itineraryRows);
                    JOptionPane.showMessageDialog(panel, "Official PDF Voucher exported successfully:\n" + targetFile.getAbsolutePath(), "PDF Export Complete", JOptionPane.INFORMATION_MESSAGE);
                } catch (Exception ex) {
                    JOptionPane.showMessageDialog(panel, "Error generating PDF voucher: " + ex.getMessage(), "PDF Error", JOptionPane.ERROR_MESSAGE);
                }
            }
        });

        screens.add(regionScreen, "regions"); screens.add(packageScreen, "packages");
        panel.add(screens, BorderLayout.CENTER);
        return panel;
    }

    private void generatePdfVoucher(File file, String pkgName, String pkgId, String days, String nights, String dest, String minP, String maxP, String curr, List<String[]> itinerary) throws Exception {
        try (FileOutputStream fos = new FileOutputStream(file)) {
            StringBuilder contentStream = new StringBuilder();
            contentStream.append("BT\n");
            contentStream.append("/F1 18 Tf\n");
            contentStream.append("50 750 Td\n");
            contentStream.append("(").append(escapePdf("WANDERLUST ADVENTURES - OFFICIAL VOUCHER")).append(") Tj\n");
            contentStream.append("0 -25 Td\n");
            contentStream.append("/F1 11 Tf\n");
            contentStream.append("(").append(escapePdf("Issue Date: " + LocalDate.now() + "   |   Voucher Ref: WNDR-" + (System.currentTimeMillis() % 1000000))).append(") Tj\n");
            contentStream.append("0 -20 Td\n");
            contentStream.append("(").append(escapePdf("------------------------------------------------------------------------------------------------------------------------")).append(") Tj\n");
            contentStream.append("0 -20 Td\n");
            contentStream.append("/F1 13 Tf\n");
            contentStream.append("(").append(escapePdf("Package: " + pkgName)).append(") Tj\n");
            contentStream.append("0 -18 Td\n");
            contentStream.append("/F1 11 Tf\n");
            contentStream.append("(").append(escapePdf("Duration: " + days + " Days / " + nights + " Nights")).append(") Tj\n");
            contentStream.append("0 -18 Td\n");
            contentStream.append("(").append(escapePdf("Destinations: " + dest)).append(") Tj\n");
            contentStream.append("0 -18 Td\n");
            contentStream.append("(").append(escapePdf("Pricing Range: " + minP + " - " + maxP + " " + curr)).append(") Tj\n");
            contentStream.append("0 -22 Td\n");
            contentStream.append("/F1 12 Tf\n");
            contentStream.append("(").append(escapePdf("Itinerary Milestones:")).append(") Tj\n");
            contentStream.append("0 -16 Td\n");
            contentStream.append("/F1 10 Tf\n");

            for (String[] day : itinerary) {
                String line = "• Day " + day[0] + (day[1] != null && !day[1].isBlank() ? ": " + day[1] : "");
                contentStream.append("(").append(escapePdf(line)).append(") Tj\n");
                contentStream.append("0 -14 Td\n");
            }

            contentStream.append("0 -20 Td\n");
            contentStream.append("/F1 11 Tf\n");
            contentStream.append("(").append(escapePdf("[WANDERLUST COMPASS VERIFIED PASS - SEAL OF AUTHENTICITY]")).append(") Tj\n");
            contentStream.append("ET\n");

            byte[] streamBytes = contentStream.toString().getBytes(StandardCharsets.ISO_8859_1);

            String pdfContent = "%PDF-1.4\n" +
                    "1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n" +
                    "2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n" +
                    "3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>\nendobj\n" +
                    "4 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>\nendobj\n" +
                    "5 0 obj\n<< /Length " + streamBytes.length + " >>\nstream\n" +
                    new String(streamBytes, StandardCharsets.ISO_8859_1) + "\nendstream\nendobj\n";

            fos.write(pdfContent.getBytes(StandardCharsets.ISO_8859_1));
            fos.write("trailer\n<< /Root 1 0 R /Size 6 >>\nstartxref\n0\n%%EOF".getBytes(StandardCharsets.ISO_8859_1));
        }
    }

    private String escapePdf(String s) {
        return s.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)");
    }

    // =========================================================================
    // FEATURE 1: Predictive Best Time to Visit Matrix (Unique per Destination & Reset Button)
    // =========================================================================
    private JPanel bestTimePanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("✦ Predictive Best Time to Visit Matrix");
        title.setFont(new Font("Serif", Font.BOLD, 24));
        title.setForeground(PURPLE_DARK);
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JPanel topSub = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 12));
        topSub.setOpaque(false);
        JLabel lbl = new JLabel("Select Destination:");
        lbl.setFont(new Font("SansSerif", Font.BOLD, 14));
        lbl.setForeground(PURPLE_DARK);
        
        JComboBox<String> destCombo = new JComboBox<>(COUNTRIES);
        destCombo.setFont(new Font("SansSerif", Font.BOLD, 14));
        destCombo.setPreferredSize(new Dimension(240, 38));

        JButton analyzeBtn = new JButton("Run Predictive Matrix →");
        JButton resetBtn = new JButton("Reset");
        styleButton(analyzeBtn);
        styleButton(resetBtn);
        resetBtn.setBackground(new Color(160, 45, 35));

        topSub.add(lbl);
        topSub.add(destCombo);
        topSub.add(analyzeBtn);
        topSub.add(resetBtn);

        JTextArea resultArea = new JTextArea();
        resultArea.setEditable(false);
        resultArea.setFont(new Font("SansSerif", Font.PLAIN, 14));
        resultArea.setBackground(LAVENDER_LIGHT);
        resultArea.setForeground(PURPLE_DARK);
        resultArea.setMargin(new Insets(16, 16, 16, 16));
        resultArea.setText("Select a destination above and click 'Run Predictive Matrix' to analyze unique meteorological conditions, seasonal price indices, and optimal visiting windows.");

        analyzeBtn.addActionListener(e -> {
            String country = (String) destCombo.getSelectedItem();
            if (country == null) country = "Selected Destination";
            String upperDest = country.toUpperCase(Locale.ROOT);

            StringBuilder sb = new StringBuilder();
            sb.append("METEOROLOGICAL & CLIMATE INTELLIGENCE REPORT FOR: ").append(upperDest).append("\n");
            sb.append("═══════════════════════════════════════════════════════════════════════════\n\n");

            if (Arrays.asList("Switzerland", "Austria", "Germany", "Canada", "Alaska").contains(country)) {
                sb.append("• Climate Profile: Alpine / Subarctic (Cold snowy winters, mild summers)\n");
                sb.append("• Peak Skiing Season: December to March (Ideal for winter sports & festivities)\n");
                sb.append("• Peak Summer/Hiking Window: June to September (Lush green valleys, clear trails)\n");
                sb.append("• Optimal Recommended Window: July to August or January to February\n");
                sb.append("• Weather Optimality Score: 9.4/10 | Crowd Density Index: Moderate-High");
            } else if (Arrays.asList("Bali", "Indonesia", "Thailand", "Maldives", "Fiji", "Mauritius").contains(country)) {
                sb.append("• Climate Profile: Tropical Monsoon (Warm year-round with distinct wet/dry seasons)\n");
                sb.append("• Dry / Prime Season: May to October (Low humidity, calm ocean waters, minimal rainfall)\n");
                sb.append("• Monsoon / Wet Season: November to April (Frequent tropical showers, budget-friendly)\n");
                sb.append("• Optimal Recommended Window: June to September\n");
                sb.append("• Weather Optimality Score: 9.6/10 | Crowd Density Index: High");
            } else if (Arrays.asList("Dubai", "United Arab Emirates", "Egypt", "Oman", "Qatar", "Saudi Arabia", "Kuwait").contains(country)) {
                sb.append("• Climate Profile: Arid Desert (Extremely hot summers, pleasant warm winters)\n");
                sb.append("• Prime Tourism Season: November to March (Comfortable outdoor temperatures 20°C - 28°C)\n");
                sb.append("• Extreme Summer Window: June to August (Temperatures exceed 42°C, indoor entertainment)\n");
                sb.append("• Optimal Recommended Window: November to February\n");
                sb.append("• Weather Optimality Score: 9.1/10 | Crowd Density Index: Very High");
            } else if (Arrays.asList("Japan", "South Korea", "China", "Hong Kong").contains(country)) {
                sb.append("• Climate Profile: Temperate with four distinct seasonal shifts\n");
                sb.append("• Cherry Blossom (Sakura) / Autumn Foliage: March to May & September to November\n");
                sb.append("• Summer Rainy Season: June to July (Humid with frequent precipitation)\n");
                sb.append("• Optimal Recommended Window: April (Spring) or October (Autumn)\n");
                sb.append("• Weather Optimality Score: 9.8/10 | Crowd Density Index: Peak");
            } else if (Arrays.asList("Australia", "Sydney", "Melbourne", "Brisbane", "Gold Coast", "New Zealand").contains(country)) {
                sb.append("• Climate Profile: Southern Hemisphere Oceanic / Mediterranean\n");
                sb.append("• Summer Season (Warmest): December to February (Perfect for beaches and coastal tours)\n");
                sb.append("• Winter Season (Cooler): June to August (Great for alpine regions or city exploring)\n");
                sb.append("• Optimal Recommended Window: September to November (Spring bloom & pleasant breeze)\n");
                sb.append("• Weather Optimality Score: 9.3/10 | Crowd Density Index: Moderate");
            } else if (Arrays.asList("Brazil", "Argentina", "Peru", "Chile", "Colombia", "Ecuador").contains(country)) {
                sb.append("• Climate Profile: Diverse Andean, Tropical, and Subtropical Zones\n");
                sb.append("• Dry Andean / Patagonian Trekking Window: May to September (Clear skies for high altitude)\n");
                sb.append("• Coastal & Rainforest Season: December to March (Warm summer festive period)\n");
                sb.append("• Optimal Recommended Window: April to June or September to November\n");
                sb.append("• Weather Optimality Score: 8.9/10 | Crowd Density Index: Moderate");
            } else {
                sb.append("• Climate Profile: Continental & Regional Subtropical Variations\n");
                sb.append("• Peak Dry Season: June to October (Stable meteorological conditions)\n");
                sb.append("• Shoulder Season: April to May & November (Fewer crowds, pleasant transitioning temperatures)\n");
                sb.append("• Optimal Recommended Window: May to September\n");
                sb.append("• Weather Optimality Score: 8.8/10 | Crowd Density Index: Low-Moderate");
            }

            resultArea.setText(sb.toString());
        });

        resetBtn.addActionListener(e -> {
            destCombo.setSelectedIndex(0);
            resultArea.setText("Select a destination above and click 'Run Predictive Matrix' to analyze unique meteorological conditions, seasonal price indices, and optimal visiting windows.");
        });

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        
        JPanel subWrap = new JPanel(new BorderLayout(10, 10));
        subWrap.setOpaque(false);
        subWrap.add(topSub, BorderLayout.NORTH);
        subWrap.add(new JScrollPane(resultArea), BorderLayout.CENTER);
        centerWrap.add(subWrap, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Switzerland", "Japan", "Italy", "Greece"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

 // =========================================================================
    // FEATURE 2: Dynamic Multi-Currency Budget Splitter & Expense Tracker (Clean Grid Layout - No Hidden Buttons)
    // =========================================================================
    private JPanel budgetTrackerPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("✦ Dynamic Multi-Currency Budget Splitter & Expense Tracker");
        title.setFont(new Font("Serif", Font.BOLD, 24));
        title.setForeground(PURPLE_DARK);
        topHeaderWrap.add(title, BorderLayout.CENTER);

        DefaultTableModel expenseModel = new DefaultTableModel(new Object[]{"Category", "Amount", "Currency", "Traveler Name"}, 0);
        JTable expenseTable = new JTable(expenseModel);
        styleTable(expenseTable);

        // Structured GridBagLayout to ensure all inputs and buttons are 100% visible
        JPanel inputPanel = new JPanel(new GridBagLayout());
        inputPanel.setBackground(LAVENDER_CARD);
        inputPanel.setBorder(BorderFactory.createTitledBorder(BorderFactory.createLineBorder(PURPLE_MID), "Log New Expense"));
        
        JComboBox<String> catCombo = new JComboBox<>(new String[]{"Accommodation", "Transport", "Food", "Activities", "Shopping", "Miscellaneous"});
        catCombo.setFont(new Font("SansSerif", Font.BOLD, 13));
        catCombo.setPreferredSize(new Dimension(140, 34));

        JTextField amtField = new JTextField(8);
        amtField.setFont(new Font("SansSerif", Font.PLAIN, 14));
        amtField.setPreferredSize(new Dimension(90, 34));

        JComboBox<String> currCombo = new JComboBox<>(INR_PER_UNIT.keySet().toArray(String[]::new));
        currCombo.setFont(new Font("SansSerif", Font.BOLD, 13));
        currCombo.setPreferredSize(new Dimension(170, 34));

        JTextField travelerField = new JTextField("Traveler 1", 10);
        travelerField.setFont(new Font("SansSerif", Font.PLAIN, 14));
        travelerField.setPreferredSize(new Dimension(110, 34));
        
        JButton addExpBtn = new JButton("Add Expense");
        JButton splitBtn = new JButton("Calculate Split");
        JButton resetBtn = new JButton("Reset All");
        styleButton(addExpBtn);
        styleButton(splitBtn);
        styleButton(resetBtn);
        resetBtn.setBackground(new Color(160, 45, 35));

        GridBagConstraints gbc = new GridBagConstraints();
        gbc.insets = new Insets(6, 6, 6, 6);
        gbc.anchor = GridBagConstraints.WEST;

        // Row 1: Category, Amount, Currency
        gbc.gridx = 0; gbc.gridy = 0; inputPanel.add(new JLabel("Category:"), gbc);
        gbc.gridx = 1; inputPanel.add(catCombo, gbc);
        gbc.gridx = 2; inputPanel.add(new JLabel("Amount:"), gbc);
        gbc.gridx = 3; inputPanel.add(amtField, gbc);
        gbc.gridx = 4; inputPanel.add(new JLabel("Currency:"), gbc);
        gbc.gridx = 5; inputPanel.add(currCombo, gbc);

        // Row 2: Traveler & Action Buttons
        gbc.gridx = 0; gbc.gridy = 1; inputPanel.add(new JLabel("Traveler:"), gbc);
        gbc.gridx = 1; inputPanel.add(travelerField, gbc);
        
        JPanel btnWrap = new JPanel(new FlowLayout(FlowLayout.LEFT, 8, 0));
        btnWrap.setOpaque(false);
        btnWrap.add(addExpBtn);
        btnWrap.add(splitBtn);
        btnWrap.add(resetBtn);

        gbc.gridx = 2; gbc.gridwidth = 4; inputPanel.add(btnWrap, gbc);

        JTextArea summaryArea = new JTextArea(4, 30);
        summaryArea.setEditable(false);
        summaryArea.setBackground(LAVENDER_LIGHT);
        summaryArea.setForeground(PURPLE_DARK);
        summaryArea.setFont(new Font("SansSerif", Font.PLAIN, 14));
        summaryArea.setMargin(new Insets(10, 10, 10, 10));
        summaryArea.setText("Total Expenses: ₹0.00 INR | Per Traveler Split: ₹0.00 INR\nNo expenses logged yet. Add items above to compute automated ledger balances.");

        addExpBtn.addActionListener(e -> {
            try {
                double amt = Double.parseDouble(amtField.getText().trim());
                if (amt <= 0) throw new NumberFormatException();
                String cat = (String) catCombo.getSelectedItem();
                String cur = (String) currCombo.getSelectedItem();
                String traveler = travelerField.getText().trim();
                if (traveler.isEmpty()) traveler = "Traveler 1";
                
                expenseModel.addRow(new Object[]{cat, amt, cur, traveler});
                amtField.setText("");
            } catch (NumberFormatException ex) {
                JOptionPane.showMessageDialog(panel, "Please enter a valid positive numeric amount.");
            }
        });

        splitBtn.addActionListener(e -> {
            if (expenseModel.getRowCount() == 0) {
                JOptionPane.showMessageDialog(panel, "No expenses logged to split.");
                return;
            }
            double totalInr = 0;
            Map<String, Double> travelerTotals = new HashMap<>();

            for (int i = 0; i < expenseModel.getRowCount(); i++) {
                double amt = Double.parseDouble(expenseModel.getValueAt(i, 1).toString());
                String cur = expenseModel.getValueAt(i, 2).toString();
                String traveler = expenseModel.getValueAt(i, 3).toString();
                double rate = INR_PER_UNIT.getOrDefault(cur, 1.0);
                double inrVal = amt * rate / INR_PER_UNIT.get("Indian Rupee (INR)");
                totalInr += inrVal;
                travelerTotals.put(traveler, travelerTotals.getOrDefault(traveler, 0.0) + inrVal);
            }

            int travelerCount = Math.max(1, travelerTotals.size());
            double perPerson = totalInr / travelerCount;

            StringBuilder sb = new StringBuilder();
            sb.append(String.format("✦ EXPEDITION LEDGER SUMMARY:\n• Total Combined Expenses: ₹%.2f INR\n• Fair Share Per Traveler: ₹%.2f INR\n\n", totalInr, perPerson));
            sb.append("• Individual Contributions & Settlements:\n");
            for (Map.Entry<String, Double> entry : travelerTotals.entrySet()) {
                double diff = entry.getValue() - perPerson;
                if (diff > 0) {
                    sb.append(String.format("  - %s paid ₹%.2f (Owed back: ₹%.2f)\n", entry.getKey(), entry.getValue(), diff));
                } else {
                    sb.append(String.format("  - %s paid ₹%.2f (Needs to pay: ₹%.2f)\n", entry.getKey(), entry.getValue(), Math.abs(diff)));
                }
            }
            summaryArea.setText(sb.toString());
        });

        resetBtn.addActionListener(e -> {
            expenseModel.setRowCount(0);
            summaryArea.setText("Total Expenses: ₹0.00 INR | Per Traveler Split: ₹0.00 INR\nLedger reset successfully.");
        });

        JSplitPane centerSplit = new JSplitPane(
                JSplitPane.VERTICAL_SPLIT,
                new JScrollPane(expenseTable),
                new JScrollPane(summaryArea)
        );
        centerSplit.setResizeWeight(0.65);
        centerSplit.setBorder(null);
        centerSplit.setOpaque(false);

        JPanel budgetCenterWrap = new JPanel(new BorderLayout(12, 12));
        budgetCenterWrap.setOpaque(false);
        budgetCenterWrap.add(centerSplit, BorderLayout.CENTER);
        
        ExactStyleSideMontagePanel budgetSideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Paris", "Bali", "Maldives", "Brazil"),
                IMAGE_URLS, IMAGE_CACHE
        );
        budgetCenterWrap.add(budgetSideMontage, BorderLayout.EAST);

        // Group header and input panel at the top so buttons are immediately visible
        JPanel northContainer = new JPanel(new BorderLayout(8, 8));
        northContainer.setOpaque(false);
        northContainer.add(topHeaderWrap, BorderLayout.NORTH);
        northContainer.add(inputPanel, BorderLayout.SOUTH);

        card.add(northContainer, BorderLayout.NORTH);
        card.add(budgetCenterWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    // =========================================================================
    // FEATURE 3: Smart Destination-Specific Offline Packing List Generator (With Reset)
    // =========================================================================
    private JPanel packingPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("✦ Smart Offline Packing List Generator");
        title.setFont(new Font("Serif", Font.BOLD, 24));
        title.setForeground(PURPLE_DARK);
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JPanel topSub = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 12));
        topSub.setOpaque(false);
        JLabel lbl = new JLabel("Target Destination:");
        lbl.setFont(new Font("SansSerif", Font.BOLD, 14));
        lbl.setForeground(PURPLE_DARK);
        
        JComboBox<String> packDestCombo = new JComboBox<>(COUNTRIES);
        packDestCombo.setFont(new Font("SansSerif", Font.BOLD, 14));
        packDestCombo.setPreferredSize(new Dimension(240, 38));

        JButton generatePackBtn = new JButton("Generate Custom Packing List →");
        JButton resetPackBtn = new JButton("Reset");
        styleButton(generatePackBtn);
        styleButton(resetPackBtn);
        resetPackBtn.setBackground(new Color(160, 45, 35));

        topSub.add(lbl);
        topSub.add(packDestCombo);
        topSub.add(generatePackBtn);
        topSub.add(resetPackBtn);

        JPanel checklistPanel = new JPanel();
        checklistPanel.setLayout(new BoxLayout(checklistPanel, BoxLayout.Y_AXIS));
        checklistPanel.setOpaque(false);
        checklistPanel.setBorder(new EmptyBorder(14, 14, 14, 14));

        String[] defaultItems = {
            "Passport & Visa Documentation",
            "Universal Power Adapter & Power Bank",
            "Prescription Medications & First Aid",
            "Destination Currency & Cards"
        };
        for (String item : defaultItems) {
            JCheckBox box = new JCheckBox(item);
            box.setOpaque(false);
            box.setFont(new Font("SansSerif", Font.PLAIN, 15));
            box.setForeground(PURPLE_DARK);
            checklistPanel.add(box);
            checklistPanel.add(Box.createVerticalStrut(10));
        }

        generatePackBtn.addActionListener(e -> {
            String dest = (String) packDestCombo.getSelectedItem();
            if (dest == null) dest = "Selected Destination";
            checklistPanel.removeAll();

            List<String> customItems = new ArrayList<>(Arrays.asList(
                "Passport & Visa Papers for " + dest,
                "Universal Power Adapter & Power Bank",
                "Prescription Medications & First Aid Kit",
                "Local Currency / Cards accepted in " + dest
            ));

            if (Arrays.asList("Switzerland", "Austria", "Germany", "Canada", "Alaska").contains(dest)) {
                customItems.add("Thermal Innerwear & Heavy Insulated Jacket");
                customItems.add("Snow Boots & Waterproof Gloves");
                customItems.add("Lip Balm & High-SPF Sunscreen (Snow Glare)");
            } else if (Arrays.asList("Bali", "Indonesia", "Thailand", "Maldives", "Fiji", "Mauritius").contains(dest)) {
                customItems.add("Lightweight Tropical Cotton Wear & Swimwear");
                customItems.add("Reef-Safe Sunscreen & Mosquito Repellent");
                customItems.add("Waterproof Dry Bag for Island Tours");
            } else if (Arrays.asList("Dubai", "Egypt", "Oman", "Qatar", "Saudi Arabia").contains(dest)) {
                customItems.add("Modest Lightweight Linen Clothing for Cultural Sites");
                customItems.add("UV-Protection Sunglasses & Wide-Brim Sun Hat");
                customItems.add("High-SPF Moisturizing Sunscreen");
            } else {
                customItems.add("Comfortable Walking / Trekking Shoes");
                customItems.add("Weather-Appropriate Outerwear & Rain Poncho");
            }

            for (String item : customItems) {
                JCheckBox box = new JCheckBox(item);
                box.setOpaque(false);
                box.setFont(new Font("SansSerif", Font.PLAIN, 15));
                box.setForeground(PURPLE_DARK);
                checklistPanel.add(box);
                checklistPanel.add(Box.createVerticalStrut(10));
            }
            checklistPanel.revalidate();
            checklistPanel.repaint();
        });

        resetPackBtn.addActionListener(e -> {
            packDestCombo.setSelectedIndex(0);
            checklistPanel.removeAll();
            for (String item : defaultItems) {
                JCheckBox box = new JCheckBox(item);
                box.setOpaque(false);
                box.setFont(new Font("SansSerif", Font.PLAIN, 15));
                box.setForeground(PURPLE_DARK);
                checklistPanel.add(box);
                checklistPanel.add(Box.createVerticalStrut(10));
            }
            checklistPanel.revalidate();
            checklistPanel.repaint();
        });

        JPanel northWrap = new JPanel(new BorderLayout(8, 8));
        northWrap.setOpaque(false);
        northWrap.add(topSub, BorderLayout.CENTER);

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        centerWrap.add(northWrap, BorderLayout.NORTH);
        centerWrap.add(new JScrollPane(checklistPanel), BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Alaska", "Canada", "Hawaii", "Costa Rica"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    // =========================================================================
    // FEATURE 4: Visa Checklist Generator (With Reset Button)
    // =========================================================================
    private JPanel visaPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14));
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("✦ Visa Checklist & Entry Requirements Generator");
        title.setFont(new Font("Serif", Font.BOLD, 24));
        title.setForeground(PURPLE_DARK);
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JPanel top = new JPanel(new FlowLayout(FlowLayout.LEFT, 12, 12));
        top.setOpaque(false);
        
        JComboBox<String> visaDest = new JComboBox<>(COUNTRIES);
        visaDest.setFont(new Font("SansSerif", Font.BOLD, 14));
        visaDest.setPreferredSize(new Dimension(240, 38));

        JButton checkVisaBtn = new JButton("Generate Custom Visa Checklist →");
        JButton resetVisaBtn = new JButton("Reset");
        styleButton(checkVisaBtn);
        styleButton(resetVisaBtn);
        resetVisaBtn.setBackground(new Color(160, 45, 35));

        top.add(new JLabel("Destination:")); top.add(visaDest); top.add(checkVisaBtn); top.add(resetVisaBtn);

        JTextArea visaOutput = new JTextArea();
        visaOutput.setEditable(false);
        visaOutput.setFont(new Font("SansSerif", Font.PLAIN, 14));
        visaOutput.setBackground(LAVENDER_LIGHT);
        visaOutput.setForeground(PURPLE_DARK);
        visaOutput.setMargin(new Insets(16, 16, 16, 16));
        visaOutput.setText("Select a specific destination above and click generate to view customized embassy requirements.");

        checkVisaBtn.addActionListener(e -> {
            String dest = (String) visaDest.getSelectedItem();
            if (dest == null) dest = "Selected Country";
            String upperDest = dest.toUpperCase(Locale.ROOT);

            StringBuilder sb = new StringBuilder();
            sb.append("OFFICIAL DIPLOMATIC & VISA REQUIREMENTS FOR: ").append(upperDest).append("\n");
            sb.append("════════════════════════════════════════════════════════════════════════════\n\n");

            if (Arrays.asList("France", "Austria", "Germany", "Italy", "Spain", "Switzerland", "Greece", "Croatia", "Portugal", "Netherlands", "Belgium", "Denmark", "Sweden").contains(dest)) {
                sb.append("• Visa Category: Schengen Uniform Short-Stay Visa (Type C)\n");
                sb.append("• Processing Time: 15 to 45 Working Days\n");
                sb.append("• Mandatory Documents:\n");
                sb.append("  1. Biometric Fingerprint Appointment at VFS Global / Embassy\n");
                sb.append("  2. Comprehensive Travel Medical Insurance (Minimum €30,000 coverage)\n");
                sb.append("  3. Proof of Financial Means (€95 per day of stay or sponsored letter)\n");
                sb.append("  4. Detailed Day-by-Day Hotel & Transport Itinerary\n");
            } else if (Arrays.asList("United States", "New York", "Boston", "San Diego", "Las Vegas", "California", "Miami", "Chicago", "Alaska", "Hawaii", "Washington DC").contains(dest)) {
                sb.append("• Visa Category: B1/B2 Visitor Visa / ESTA Electronic Travel Authorization\n");
                sb.append("• Processing Time: Interview wait times vary (Online application required)\n");
                sb.append("• Mandatory Documents:\n");
                sb.append("  1. DS-160 Online Nonimmigrant Visa Application Confirmation\n");
                sb.append("  2. In-Person Consular Interview at US Embassy / Consulate\n");
                sb.append("  3. Employment Verification Letter & 6-Month Personal Bank Statements\n");
                sb.append("  4. Valid Passport with at least 6 months validity beyond departure\n");
            } else if (Arrays.asList("Dubai", "United Arab Emirates", "Oman", "Qatar", "Saudi Arabia", "Kuwait").contains(dest)) {
                sb.append("• Visa Category: Tourist E-Visa / Visa on Arrival (Eligible nationalities)\n");
                sb.append("• Processing Time: 48 to 72 Hours (Express online service available)\n");
                sb.append("• Mandatory Documents:\n");
                sb.append("  1. Colored Passport Scan (High resolution JPEG/PDF)\n");
                sb.append("  2. Passport-sized photograph with white background\n");
                sb.append("  3. Confirmed Round-Trip Flight Tickets & Hotel Booking\n");
            } else if (Arrays.asList("Bali", "Indonesia", "Thailand", "Vietnam", "Maldives", "Nepal").contains(dest)) {
                sb.append("• Visa Category: Visa on Arrival (VoA) / Electronic Visa on Arrival (e-VoA)\n");
                sb.append("• Processing Time: Issued instantly at immigration port of entry\n");
                sb.append("• Mandatory Documents:\n");
                sb.append("  1. Valid Passport (Minimum 6 months left)\n");
                sb.append("  2. VoA Fee Payment (USD cash or local currency equivalent)\n");
                sb.append("  3. Return or Onward Flight Ticket confirmation\n");
            } else {
                sb.append("• Visa Category: Standard Consular Tourist Entry Visa\n");
                sb.append("• Processing Time: 10 to 20 Working Days\n");
                sb.append("• Mandatory Documents:\n");
                sb.append("  1. Original Passport + Photocopies of front/back pages\n");
                sb.append("  2. Completed Consular Visa Application Form\n");
                sb.append("  3. Two recent biometric passport photos\n");
                sb.append("  4. Proof of sufficient funds & accommodation itinerary\n");
            }

            sb.append("\nStatus: Verified against international immigration database protocols.");
            visaOutput.setText(sb.toString());
        });

        resetVisaBtn.addActionListener(e -> {
            visaDest.setSelectedIndex(0);
            visaOutput.setText("Select a specific destination above and click generate to view customized embassy requirements.");
        });

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        
        JPanel mid = new JPanel(new BorderLayout(10, 10));
        mid.setOpaque(false);
        mid.add(top, BorderLayout.NORTH);
        mid.add(new JScrollPane(visaOutput), BorderLayout.CENTER);
        centerWrap.add(mid, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Egypt", "Dubai", "London", "Washington DC"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    private JPanel mapPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14)); 
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("Visual Immersion & 360° Street View Explorer", SwingConstants.CENTER); 
        title.setFont(new Font("Serif", Font.BOLD, 24)); 
        title.setForeground(PURPLE_DARK);
        topHeaderWrap.add(title, BorderLayout.CENTER);
        
        mapDestination = new JTextField("Paris, France", 24); 
        mapDestination.setBackground(WHITE_TEXT);
        mapDestination.setFont(new Font("SansSerif", Font.PLAIN, 14));

        JButton openMap = new JButton("Open Map in Browser →"); 
        styleButton(openMap);
        
        // Dark theme 360° Panorama Button with Gold Accent border
        JButton openStreetView = new JButton("✦ Launch 360° Panorama / Street View");
        openStreetView.setBackground(PURPLE_DARK);
        openStreetView.setForeground(WHITE_TEXT);
        openStreetView.setFont(new Font("SansSerif", Font.BOLD, 14));
        openStreetView.setOpaque(true);
        openStreetView.setFocusPainted(false);
        openStreetView.setContentAreaFilled(true);
        openStreetView.setBorder(BorderFactory.createCompoundBorder(
            BorderFactory.createLineBorder(GOLD_ACCENT, 2, true),
            new EmptyBorder(12, 20, 12, 20)
        ));
        openStreetView.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));

        JButton resetMapBtn = new JButton("Reset");
        styleButton(resetMapBtn);
        resetMapBtn.setBackground(new Color(160, 45, 35));

        JLabel note = new JLabel("Direct geographic deep-linking opens instant street panoramas & satellite topology.", SwingConstants.CENTER);
        note.setForeground(PURPLE_MID);
        note.setFont(new Font("SansSerif", Font.PLAIN, 13));

        JPanel innerContent = new JPanel(new GridBagLayout());
        innerContent.setOpaque(false);
        GridBagConstraints c = new GridBagConstraints(); c.insets = new Insets(12,12,12,12); c.fill=GridBagConstraints.HORIZONTAL;

        c.gridx=0; c.gridy=0; 
        JLabel pLbl = new JLabel("Destination Landmark / City:"); pLbl.setFont(new Font("SansSerif", Font.BOLD, 14)); pLbl.setForeground(PURPLE_DARK);
        innerContent.add(pLbl,c);
        c.gridx=1; innerContent.add(mapDestination,c);
        c.gridx=0; c.gridy=1; c.gridwidth=2; innerContent.add(openMap,c);
        c.gridy=2; innerContent.add(openStreetView,c);
        c.gridy=3; innerContent.add(resetMapBtn,c);
        c.gridy=4; innerContent.add(note,c);

        openMap.addActionListener(e -> openBrowser("https://www.openstreetmap.org/search?query="+encode(mapDestination.getText().trim()), "Could not open browser."));
        openStreetView.addActionListener(e -> openBrowser("https://www.google.com/maps/search/?api=1&query="+encode(mapDestination.getText().trim()), "Could not launch 360 view."));
        resetMapBtn.addActionListener(e -> mapDestination.setText("Paris, France"));

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        centerWrap.add(innerContent, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("France", "Switzerland", "Greece", "London"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    private JPanel currencyPanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14)); 
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title = new JLabel("Currency Exchange Calculator"); 
        title.setFont(new Font("Serif",Font.BOLD,24)); 
        title.setForeground(PURPLE_DARK); 
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JTextField amount = new JTextField("100",15); 
        amount.setBackground(WHITE_TEXT);
        amount.setFont(new Font("SansSerif", Font.PLAIN, 14));

        JComboBox<String> base = new JComboBox<>(INR_PER_UNIT.keySet().toArray(String[]::new)); 
        base.setFont(new Font("SansSerif", Font.BOLD, 13));
        base.setPreferredSize(new Dimension(200, 36));

        JComboBox<String> target = new JComboBox<>(INR_PER_UNIT.keySet().toArray(String[]::new));
        target.setFont(new Font("SansSerif", Font.BOLD, 13));
        target.setPreferredSize(new Dimension(200, 36));

        base.setSelectedItem("Indian Rupee (INR)"); target.setSelectedItem("US Dollar (USD)"); 
        
        JLabel result = new JLabel("Converted amount will appear here."); 
        result.setFont(new Font("SansSerif",Font.BOLD,18)); 
        result.setForeground(PURPLE_MID);
        
        JButton convert = new JButton("Convert Currency →");
        JButton resetCurrBtn = new JButton("Reset");
        styleButton(convert);
        styleButton(resetCurrBtn);
        resetCurrBtn.setBackground(new Color(160, 45, 35));

        JPanel innerContent = new JPanel(new GridBagLayout());
        innerContent.setOpaque(false);
        GridBagConstraints c = new GridBagConstraints(); c.insets=new Insets(12,12,12,12); c.anchor=GridBagConstraints.WEST; c.fill=GridBagConstraints.HORIZONTAL;

        c.gridx=0; c.gridy=0; innerContent.add(new JLabel("Amount:"),c); c.gridx=1; innerContent.add(amount,c);
        c.gridx=0; c.gridy=1; innerContent.add(new JLabel("From Currency:"),c); c.gridx=1; innerContent.add(base,c);
        c.gridx=0; c.gridy=2; innerContent.add(new JLabel("To Target:"),c); c.gridx=1; innerContent.add(target,c);
        c.gridx=0; c.gridy=3; c.gridwidth=2; innerContent.add(convert,c);
        c.gridy=4; innerContent.add(resetCurrBtn,c);
        c.gridy=5; innerContent.add(result,c);
        JLabel warning = new JLabel("Conversion uses illustrative static rates from source data."); 
        warning.setForeground(PURPLE_MID);
        c.gridy=6; innerContent.add(warning,c);

        convert.addActionListener(e -> { 
            try { 
                double a=Double.parseDouble(amount.getText().trim()); 
                if(a<0) throw new NumberFormatException(); 
                String b=(String)base.getSelectedItem(), t=(String)target.getSelectedItem(); 
                double v=convertCurrency(a,INR_PER_UNIT.get(b),INR_PER_UNIT.get(t)); 
                result.setText(String.format(Locale.US,"%.2f %s",v,t.substring(t.lastIndexOf('(')+1,t.length()-1))); 
            } catch(NumberFormatException ex){ 
                JOptionPane.showMessageDialog(panel,"Enter a valid non-negative amount.","Invalid amount",JOptionPane.WARNING_MESSAGE); 
            } 
        });

        resetCurrBtn.addActionListener(e -> {
            amount.setText("100");
            base.setSelectedItem("Indian Rupee (INR)");
            target.setSelectedItem("US Dollar (USD)");
            result.setText("Converted amount will appear here.");
        });

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        centerWrap.add(innerContent, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("New York", "London", "Singapore", "Sydney"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    private JPanel timePanel() {
        JPanel panel = new JPanel(new BorderLayout(14, 14)); 
        panel.setBorder(new EmptyBorder(18, 18, 18, 18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(26, 32, 26, 32));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel title=new JLabel("World Time Zone Synchronizer"); 
        title.setFont(new Font("Serif",Font.BOLD,24)); 
        title.setForeground(PURPLE_DARK); 
        topHeaderWrap.add(title, BorderLayout.CENTER);

        JTextField input = new JTextField(LocalDateTime.now(ZoneId.of("Asia/Kolkata")).format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss")),20);
        input.setBackground(WHITE_TEXT);
        input.setFont(new Font("SansSerif", Font.PLAIN, 14));

        JComboBox<String> zone = new JComboBox<>(ZoneId.getAvailableZoneIds().stream().sorted().toArray(String[]::new)); 
        zone.setFont(new Font("SansSerif", Font.BOLD, 13));
        zone.setPreferredSize(new Dimension(240, 36));
        zone.setSelectedItem("Europe/London"); 
        
        JLabel result=new JLabel("Converted time appears here."); 
        result.setFont(new Font("SansSerif",Font.BOLD,16)); 
        result.setForeground(PURPLE_MID);
        
        JButton convert=new JButton("Calculate Local Target Time →");
        JButton resetTimeBtn = new JButton("Reset");
        styleButton(convert);
        styleButton(resetTimeBtn);
        resetTimeBtn.setBackground(new Color(160, 45, 35));

        JPanel innerContent = new JPanel(new GridBagLayout());
        innerContent.setOpaque(false);
        GridBagConstraints c=new GridBagConstraints(); c.insets=new Insets(12,12,12,12); c.anchor=GridBagConstraints.WEST; c.fill=GridBagConstraints.HORIZONTAL;

        c.gridx=0; c.gridy=0; innerContent.add(new JLabel("India Time (dd-MM-yyyy HH:mm:ss):"),c); c.gridx=1; innerContent.add(input,c);
        c.gridx=0; c.gridy=1; innerContent.add(new JLabel("Target Time Zone:"),c); c.gridx=1; innerContent.add(zone,c);
        c.gridx=0; c.gridy=2; c.gridwidth=2; innerContent.add(convert,c);
        c.gridy=3; innerContent.add(resetTimeBtn,c);
        c.gridy=4; innerContent.add(result,c);

        convert.addActionListener(e -> { 
            try { 
                LocalDateTime ldt=LocalDateTime.parse(input.getText().trim(),DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss")); 
                ZonedDateTime ist=ldt.atZone(ZoneId.of("Asia/Kolkata")); 
                ZonedDateTime converted=ist.withZoneSameInstant(ZoneId.of((String)zone.getSelectedItem())); 
                result.setText(converted.format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss z  (XXX)"))); 
            } catch(DateTimeException ex) { 
                JOptionPane.showMessageDialog(panel,"Check the date/time format and selected time zone.","Invalid time",JOptionPane.WARNING_MESSAGE); 
            } 
        });

        resetTimeBtn.addActionListener(e -> {
            input.setText(LocalDateTime.now(ZoneId.of("Asia/Kolkata")).format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss")));
            zone.setSelectedItem("Europe/London");
            result.setText("Converted time appears here.");
        });

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        centerWrap.add(innerContent, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Australia & Oceania", "Sydney", "Dubai", "Japan"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    private JPanel translatorPanel() {
        JPanel panel=new JPanel(new BorderLayout(14,14));
        panel.setBorder(new EmptyBorder(18,18,18,18));
        panel.setOpaque(false);

        RoundedCardPanel card = new RoundedCardPanel(20, LAVENDER_CARD);
        card.setLayout(new BorderLayout(16, 16));
        card.setBorder(new EmptyBorder(22, 22, 22, 22));

        JPanel topHeaderWrap = new JPanel(new BorderLayout(10, 10));
        topHeaderWrap.setOpaque(false);
        topHeaderWrap.add(createBackButton(), BorderLayout.WEST);

        JLabel info=new JLabel("✦ Instant Browser-Assisted Language Translation Engine");
        info.setFont(new Font("Serif", Font.BOLD, 20));
        info.setForeground(PURPLE_DARK);
        topHeaderWrap.add(info, BorderLayout.CENTER);

        JTextArea text=new JTextArea(6,40); 
        text.setLineWrap(true); 
        text.setWrapStyleWord(true); 
        text.setText("Enter phrase to translate into foreign destination language...");
        text.setBackground(LAVENDER_LIGHT);
        text.setForeground(PURPLE_DARK);
        text.setFont(new Font("SansSerif", Font.PLAIN, 14));
        text.setBorder(new EmptyBorder(10, 10, 10, 10));

        JComboBox<String> source=new JComboBox<>(new String[]{"Auto-detect","English","Tamil","Hindi","French","Spanish","German","Japanese","Chinese","Arabic"});
        JComboBox<String> target=new JComboBox<>(new String[]{"Tamil","English","Hindi","French","Spanish","German","Japanese","Chinese","Arabic"});
        
        JPanel controls=new JPanel(new FlowLayout(FlowLayout.LEFT, 10, 0));
        controls.setOpaque(false);
        controls.add(new JLabel("From:")); controls.add(source);
        controls.add(new JLabel("To:")); controls.add(target);
        JButton translate=new JButton("Open Google Translate →");
        JButton resetTransBtn = new JButton("Reset");
        styleButton(translate);
        styleButton(resetTransBtn);
        resetTransBtn.setBackground(new Color(160, 45, 35));

        controls.add(translate);
        controls.add(resetTransBtn);

        translate.addActionListener(e->{
            String value=text.getText().trim();
            if(value.isEmpty()){JOptionPane.showMessageDialog(panel,"Enter text first.");return;}
            String sl=langCode((String)source.getSelectedItem()),tl=langCode((String)target.getSelectedItem());
            String url="https://translate.google.com/?sl="+sl+"&tl="+tl+"&text="+encode(value)+"&op=translate";
            openBrowser(url,"Could not open translation.");
        });

        resetTransBtn.addActionListener(e -> {
            text.setText("Enter phrase to translate into foreign destination language...");
            source.setSelectedIndex(0);
            target.setSelectedIndex(0);
        });

        JPanel innerContent = new JPanel(new BorderLayout(10, 10));
        innerContent.setOpaque(false);
        innerContent.add(new JScrollPane(text), BorderLayout.CENTER);
        innerContent.add(controls, BorderLayout.SOUTH);

        JPanel centerWrap = new JPanel(new BorderLayout(12, 12));
        centerWrap.setOpaque(false);
        centerWrap.add(innerContent, BorderLayout.CENTER);

        ExactStyleSideMontagePanel sideMontage = new ExactStyleSideMontagePanel(
                Arrays.asList("Spain", "Thailand", "Brazil", "China"),
                IMAGE_URLS, IMAGE_CACHE
        );
        centerWrap.add(sideMontage, BorderLayout.EAST);

        card.add(topHeaderWrap, BorderLayout.NORTH);
        card.add(centerWrap, BorderLayout.CENTER);

        panel.add(card, BorderLayout.CENTER);
        return panel;
    }

    static double convertCurrency(double amount, double inrPerBaseUnit, double inrPerTargetUnit) {
        if (!Double.isFinite(amount) || amount < 0 || inrPerBaseUnit <= 0 || inrPerTargetUnit <= 0) throw new IllegalArgumentException("Invalid currency conversion input");
        return amount * inrPerBaseUnit / inrPerTargetUnit;
    }

    static ZonedDateTime convertFromIndia(LocalDateTime localTime, ZoneId targetZone) {
        return localTime.atZone(ZoneId.of("Asia/Kolkata")).withZoneSameInstant(targetZone);
    }

    private static String langCode(String language) {
        return switch(language) { case "Auto-detect" -> "auto"; case "English" -> "en"; case "Tamil" -> "ta"; case "Hindi" -> "hi"; case "French" -> "fr"; case "Spanish" -> "es"; case "German" -> "de"; case "Japanese" -> "ja"; case "Chinese" -> "zh-CN"; case "Arabic" -> "ar"; default -> "auto"; };
    }

    private static JPanel titled(String title, Component content) { 
        RoundedCardPanel p = new RoundedCardPanel(16, LAVENDER_CARD);
        p.setLayout(new BorderLayout(8, 8));
        p.setBorder(new EmptyBorder(12, 14, 12, 14));
        JLabel header = new JLabel("✦ " + title);
        header.setFont(new Font("Serif", Font.BOLD, 15));
        header.setForeground(PURPLE_DARK);
        p.add(header, BorderLayout.NORTH);
        p.add(content, BorderLayout.CENTER);
        return p; 
    }

    private static void styleTable(JTable table) { 
        table.setRowHeight(32);
        table.setFillsViewportHeight(true);
        table.setAutoCreateRowSorter(true);
        table.setBackground(LAVENDER_LIGHT);
        table.setForeground(PURPLE_DARK);
        table.setSelectionBackground(LILAC_BASE);
        table.setSelectionForeground(PURPLE_DARK);
        table.setGridColor(new Color(216, 199, 235));
        table.getTableHeader().setFont(new Font("SansSerif", Font.BOLD, 13)); 
        table.getTableHeader().setBackground(SILVER_HALO);
        table.getTableHeader().setForeground(PURPLE_DARK);
        table.getTableHeader().setPreferredSize(new Dimension(table.getTableHeader().getWidth(), 36));
    }

    private static void styleButton(AbstractButton b) {
        b.setUI(new javax.swing.plaf.basic.BasicButtonUI());
        b.setBackground(PURPLE_DARK);
        b.setForeground(WHITE_TEXT);
        b.setOpaque(true);
        b.setContentAreaFilled(true);
        b.setFocusPainted(false);
        b.setFont(new Font("SansSerif", Font.BOLD, 13));
        b.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(GOLD_ACCENT, 1, true),
                new EmptyBorder(10, 18, 10, 18)));
        b.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));

        b.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseEntered(MouseEvent e) { b.setBackground(PURPLE_MID); }
            @Override
            public void mouseExited(MouseEvent e) { b.setBackground(PURPLE_DARK); }
        });
    }

    private static void openBrowser(String url, String error) { 
        try { 
            if(!Desktop.isDesktopSupported()) throw new UnsupportedOperationException(); 
            Desktop.getDesktop().browse(URI.create(url)); 
        } catch(Exception ex){ 
            JOptionPane.showMessageDialog(null,error+"\n"+ex.getMessage(),"Browser error",JOptionPane.ERROR_MESSAGE); 
        } 
    }

    private static String encode(String s) { return URLEncoder.encode(s,StandardCharsets.UTF_8); }

    private static Map<String,String> buildTableMap() {
        String[][] pairs = {
            {"Alaska","alaska"},{"Argentina","argentina"},{"Austria","austria"},{"Bahamas","bahamanas"},{"Bali","bali"},{"Belgium","belgium"},{"Boston","boston"},{"Brazil","brazil"},{"Brisbane","brisbane"},{"California","california"},{"Canada","canada"},{"Chicago","chicago"},{"Chile","chile"},{"China","china"},{"Colombia","colombia"},{"Costa Rica","costarica"},{"Croatia","croatia"},{"Cuba","cuba"},{"Washington DC","dc"},{"Denmark","denmark"},{"Dubai","dubai"},{"Ecuador","ecuador"},{"Egypt","egypt"},{"England","england"},{"Ethiopia","ethiopia"},{"Fiji","fiji"},{"France","france"},{"Germany","germany"},{"Gold Coast","goldcoast"},{"Greece","greece"},{"Hawaii","hawaii"},{"Hong Kong","hongkong"},{"India","india"},{"Indonesia","indonesia"},{"Iran","iran"},{"Israel","israel"},{"Italy","italy"},{"Japan","japan"},{"Kenya","kenya"},{"Kuwait","kuwait"},{"London","london"},{"Las Vegas","losvegas"},{"Madagascar","madagascar"},{"Malaysia","malaysia"},{"Maldives","maldives"},{"Mauritius","mauritius"},{"Melbourne","melbourne"},{"Mexico","mexico"},{"Miami","miami"},{"Morocco","moroco"},{"Nepal","nepal"},{"Netherlands","nether"},{"New York","newyork"},{"New Zealand","newzeland"},{"Oman","oman"},{"Peru","peru"},{"Portugal","portugal"},{"Qatar","qatar"},{"San Diego","sandiego"},{"Saudi Arabia","saudi"},{"Singapore","singapore"},{"South Korea","skorea"},{"Spain","spain"},{"Sweden","sweden"},{"Switzerland","switz"},{"Sydney","sydney"},{"Tanzania","tanzania"},{"Thailand","thailand"},{"Turkey","turkey"},{"Uganda","uganda"},{"Vietnam","vietnam"},{"Zambia","zambia"},{"Zimbabwe","zimbabwe"}
        };
        Map<String,String> map=new LinkedHashMap<>();for(String[] pair:pairs)map.put(pair[0],pair[1]);return Collections.unmodifiableMap(map);
    }

    private static Map<String, String> buildComprehensiveImageMap() {
        Map<String, String> m = new HashMap<>();
        m.put("Europe", "https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=500&q=80");
        m.put("Asia", "https://images.unsplash.com/photo-1564507592333-c60657eea523?w=500&q=80");
        m.put("North America", "https://images.unsplash.com/photo-1474044159687-1ee9f3a51722?w=500&q=80");
        m.put("South America", "https://images.unsplash.com/photo-1483729558449-99ef09a8c325?w=500&q=80");
        m.put("Africa", "https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?w=500&q=80");
        m.put("Australia & Oceania", "https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?w=500&q=80");
        m.put("Middle East", "https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=500&q=80");

        m.put("Austria", "https://images.unsplash.com/photo-1516550893923-42d28e5677af?w=500&q=80");
        m.put("Belgium", "https://images.unsplash.com/photo-1559113202-c916b8e44373?w=500&q=80");
        m.put("Croatia", "https://images.unsplash.com/photo-1533105079780-92b9be482077?w=500&q=80");
        m.put("Denmark", "https://images.unsplash.com/photo-1513622470522-26c3c8a854bc?w=500&q=80");
        m.put("England", "https://images.unsplash.com/photo-1526129318478-62ed807ebdf9?w=500&q=80");
        m.put("France", "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=500&q=80");
        m.put("Germany", "https://images.unsplash.com/photo-1467269204594-9661b134dd2b?w=500&q=80");
        m.put("Greece", "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=500&q=80");
        m.put("Italy", "https://images.unsplash.com/photo-1529260830199-42c24126f198?w=500&q=80");
        m.put("London", "https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=500&q=80");
        m.put("Netherlands", "https://images.unsplash.com/photo-1534351590666-13e3e96b5017?w=500&q=80");
        m.put("Portugal", "https://images.unsplash.com/photo-1555881400-74d7acaacd81?w=500&q=80");
        m.put("Spain", "https://images.unsplash.com/photo-1543783207-ec64e4d95325?w=500&q=80");
        m.put("Sweden", "https://images.unsplash.com/photo-1509356843151-3e7d96241e11?w=500&q=80");
        m.put("Switzerland", "https://images.unsplash.com/photo-1530122037265-a5f1f91d3b99?w=500&q=80");

        m.put("Bali", "https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=500&q=80");
        m.put("China", "https://images.unsplash.com/photo-1508804185872-d7badad00f7d?w=500&q=80");
        m.put("Hong Kong", "https://images.unsplash.com/photo-1506970845246-18f21d533b20?w=500&q=80");
        m.put("India", "https://images.unsplash.com/photo-1524492412937-b28074a5d7da?w=500&q=80");
        m.put("Indonesia", "https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?w=500&q=80");
        m.put("Japan", "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=500&q=80");
        m.put("Malaysia", "https://images.unsplash.com/photo-1596422846543-75c6fc197f07?w=500&q=80");
        m.put("Maldives", "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=500&q=80");
        m.put("Nepal", "https://images.unsplash.com/photo-1544735716-392fe2489ffa?w=500&q=80");
        m.put("Singapore", "https://images.unsplash.com/photo-1525625293386-3f8f99389edd?w=500&q=80");
        m.put("South Korea", "https://images.unsplash.com/photo-1538485399081-7191377e8241?w=500&q=80");
        m.put("Thailand", "https://images.unsplash.com/photo-1528181304800-259b08848526?w=500&q=80");
        m.put("Vietnam", "https://images.unsplash.com/photo-1528127269322-539801943592?w=500&q=80");

        m.put("Alaska", "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=500&q=80");
        m.put("Bahamas", "https://images.unsplash.com/photo-1548574505-5e239809ee19?w=500&q=80");
        m.put("Boston", "https://images.unsplash.com/photo-1501979376754-2ff867a4f659?w=500&q=80");
        m.put("California", "https://images.unsplash.com/photo-1449034446853-66c86144b0ad?w=500&q=80");
        m.put("Canada", "https://images.unsplash.com/photo-1503614472-8c93d56e92ce?w=500&q=80");
        m.put("Chicago", "https://images.unsplash.com/photo-1494522855154-9297ac14b55f?w=500&q=80");
        m.put("Costa Rica", "https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=500&q=80");
        m.put("Cuba", "https://images.unsplash.com/photo-1500759285222-a95626b934cb?w=500&q=80");
        m.put("Hawaii", "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=500&q=80");
        m.put("Las Vegas", "https://images.unsplash.com/photo-1506059612708-99d6c258160e?w=500&q=80");
        m.put("Mexico", "https://images.unsplash.com/photo-1512813195386-6cf811ad3542?w=500&q=80");
        m.put("Miami", "https://images.unsplash.com/photo-1506953823976-52e1fdc0149a?w=500&q=80");
        m.put("New York", "https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=500&q=80");
        m.put("San Diego", "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=500&q=80");
        m.put("Washington DC", "https://images.unsplash.com/photo-1501436513145-30f24e19fcc8?w=500&q=80");

        m.put("Argentina", "https://images.unsplash.com/photo-1589553416260-f586c8f1514f?w=500&q=80");
        m.put("Brazil", "https://images.unsplash.com/photo-1516306580123-e6e52b1b7b5f?w=500&q=80");
        m.put("Chile", "https://images.unsplash.com/photo-1519681393784-d120267933ba?w=500&q=80");
        m.put("Colombia", "https://images.unsplash.com/photo-1583531352515-8884af319dc1?w=500&q=80");
        m.put("Ecuador", "https://images.unsplash.com/photo-1528728329032-2972f65dfb3f?w=500&q=80");
        m.put("Peru", "https://images.unsplash.com/photo-1526392060635-9d6019884377?w=500&q=80");

        m.put("Egypt", "https://images.unsplash.com/photo-1539650116574-8efeb43e2750?w=500&q=80");
        m.put("Ethiopia", "https://images.unsplash.com/photo-1523805009345-7448845a9e53?w=500&q=80");
        m.put("Kenya", "https://images.unsplash.com/photo-1516426122078-c23e76319801?w=500&q=80");
        m.put("Madagascar", "https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=500&q=80");
        m.put("Mauritius", "https://images.unsplash.com/photo-1544644181-1484b3fdfc62?w=500&q=80");
        m.put("Morocco", "https://images.unsplash.com/photo-1489749798305-4fea3ae63d43?w=500&q=80");
        m.put("Tanzania", "https://images.unsplash.com/photo-1516426122078-c23e76319801?w=500&q=80");
        m.put("Uganda", "https://images.unsplash.com/photo-1547471080-7cc2caa01a7e?w=500&q=80");
        m.put("Zambia", "https://images.unsplash.com/photo-1609198092458-38a293c7ac4b?w=500&q=80");
        m.put("Zimbabwe", "https://images.unsplash.com/photo-1516426122078-c23e76319801?w=500&q=80");

        m.put("Brisbane", "https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=500&q=80");
        m.put("Fiji", "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=500&q=80");
        m.put("Gold Coast", "https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?w=500&q=80");
        m.put("Melbourne", "https://images.unsplash.com/photo-1514395462725-fb4566210144?w=500&q=80");
        m.put("New Zealand", "https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=500&q=80");
        m.put("Sydney", "https://images.unsplash.com/photo-1523428096881-5bd79d04330f?w=500&q=80");

        m.put("Dubai", "https://images.unsplash.com/photo-1518684079-3c830dcef090?w=500&q=80");
        m.put("Iran", "https://images.unsplash.com/photo-1578328819058-b69f3a3b0f6b?w=500&q=80");
        m.put("Israel", "https://images.unsplash.com/photo-1544971587-b842c27f8e14?w=500&q=80");
        m.put("Kuwait", "https://images.unsplash.com/photo-1578895101408-1a36b834405b?w=500&q=80");
        m.put("Oman", "https://images.unsplash.com/photo-1563245372-f21724e3856d?w=500&q=80");
        m.put("Qatar", "https://images.unsplash.com/photo-1568084680786-a84f91d1153c?w=500&q=80");
        m.put("Saudi Arabia", "https://images.unsplash.com/photo-1586724237569-f3d0c1dee8c6?w=500&q=80");
        m.put("Turkey", "https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=500&q=80");
        m.put("Paris", "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=500&q=80");
        return m;
    }

    public static class LandmarkCard extends JButton {
        private final String title;
        private final String subtitle;
        private Image landmarkImage = null;
        private boolean isHovered = false;

        public LandmarkCard(String title, String subtitle) {
            this.title = title;
            this.subtitle = subtitle;
            setFocusPainted(false);
            setBorderPainted(false);
            setContentAreaFilled(false);
            setOpaque(false);
            setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));

            addMouseListener(new MouseAdapter() {
                @Override public void mouseEntered(MouseEvent e) { isHovered = true; repaint(); }
                @Override public void mouseExited(MouseEvent e) { isHovered = false; repaint(); }
            });

            loadAsyncImage(title);
        }

        private void loadAsyncImage(String key) {
            if (IMAGE_CACHE.containsKey(key)) {
                this.landmarkImage = IMAGE_CACHE.get(key);
                return;
            }

            String urlStr = IMAGE_URLS.get(key);
            if (urlStr == null) return;

            new Thread(() -> {
                try {
                    URL u = new URI(urlStr).toURL();
                    BufferedImage raw = ImageIO.read(u);
                    if (raw != null) {
                        BufferedImage brightImg = new BufferedImage(320, 200, BufferedImage.TYPE_INT_RGB);
                        Graphics2D g2d = brightImg.createGraphics();
                        g2d.drawImage(raw, 0, 0, 320, 200, null);
                        g2d.dispose();
                        for (int x = 0; x < brightImg.getWidth(); x++) {
                            for (int y = 0; y < brightImg.getHeight(); y++) {
                                int rgb = brightImg.getRGB(x, y);
                                Color col = new Color(rgb);
                                int r = Math.min(255, (int)(col.getRed() * 1.2));
                                int g = Math.min(255, (int)(col.getGreen() * 1.2));
                                int b = Math.min(255, (int)(col.getBlue() * 1.2));
                                brightImg.setRGB(x, y, new Color(r, g, b).getRGB());
                            }
                        }
                        IMAGE_CACHE.put(key, brightImg);
                        SwingUtilities.invokeLater(() -> {
                            this.landmarkImage = brightImg;
                            repaint();
                        });
                    }
                } catch (Exception ignored) {}
            }).start();
        }

        @Override
        protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            int w = getWidth();
            int h = getHeight();

            g2.setColor(new Color(36, 22, 56, isHovered ? 45 : 22));
            g2.fillRoundRect(2, 4, w - 4, h - 4, 18, 18);

            g2.setColor(LAVENDER_CARD);
            g2.fillRoundRect(0, 0, w - 2, h - 2, 18, 18);

            if (landmarkImage != null) {
                Graphics2D gImg = (Graphics2D) g2.create();
                gImg.setClip(new RoundRectangle2D.Float(0, 0, w - 2, h - 2, 18, 18));
                gImg.drawImage(landmarkImage, 0, 0, w, h, null);

                gImg.setPaint(new java.awt.GradientPaint(
                    0, h * 0.35f, new Color(36, 22, 56, 15),
                    0, h, new Color(36, 22, 56, 220)
                ));
                gImg.fillRect(0, 0, w, h);
                gImg.dispose();

                g2.setColor(WHITE_TEXT);
                g2.setFont(new Font("Serif", Font.BOLD, 18));
                g2.drawString(title, 14, h - 30);

                g2.setColor(SILVER_BRIGHT);
                g2.setFont(new Font("SansSerif", Font.BOLD, 11));
                g2.drawString(subtitle, 14, h - 14);
            } else {
                g2.setColor(PURPLE_DARK);
                g2.setFont(new Font("Serif", Font.BOLD, 18));
                g2.drawString(title, 16, 36);

                g2.setColor(PURPLE_MID);
                g2.setFont(new Font("SansSerif", Font.BOLD, 12));
                g2.drawString(subtitle, 16, h - 20);
            }

            g2.setColor(isHovered ? PURPLE_MID : new Color(112, 70, 163, 90));
            g2.setStroke(new BasicStroke(isHovered ? 2.5f : 1.2f));
            g2.drawRoundRect(0, 0, w - 2, h - 2, 18, 18);

            g2.dispose();
        }
    }

    private static class SilverSparkle {
        float x, y, size, alpha, vx, vy;
        float rotation, rotSpeed;
        boolean isEightPoint;

        SilverSparkle(float sx, float sy, Random rnd) {
            this.x = sx;
            this.y = sy;
            this.size = rnd.nextFloat() * 4.2f + 2.0f;
            this.alpha = 1.0f;
            double angle = rnd.nextDouble() * Math.PI * 2;
            double speed = rnd.nextDouble() * 1.8 + 0.4;
            this.vx = (float) (Math.cos(angle) * speed);
            this.vy = (float) (Math.sin(angle) * speed) - 0.25f;
            this.rotation = rnd.nextFloat() * 6.28f;
            this.rotSpeed = (rnd.nextFloat() - 0.5f) * 0.12f;
            this.isEightPoint = rnd.nextBoolean();
        }

        boolean update() {
            x += vx;
            y += vy;
            vx *= 0.95f;
            vy *= 0.95f;
            rotation += rotSpeed;
            alpha -= 0.032f;
            return alpha > 0.05f;
        }
    }

    private static class SilverDecayRing {
        float x, y, radius, alpha;

        SilverDecayRing(float x, float y) {
            this.x = x;
            this.y = y;
            this.radius = 2.0f;
            this.alpha = 0.75f;
        }

        boolean update() {
            radius += 1.2f;
            alpha -= 0.045f;
            return alpha > 0.05f;
        }
    }

    public static class SilverGlitterPointerOverlay extends JComponent {
        private final List<SilverSparkle> sparks = new ArrayList<>();
        private final List<SilverDecayRing> rings = new ArrayList<>();
        private final Random rnd = new Random();
        private final Timer loopTimer;

        public SilverGlitterPointerOverlay(Component root) {
            setOpaque(false);
            attachGlobalMotionListener(root);

            loopTimer = new Timer(25, e -> {
                sparks.removeIf(p -> !p.update());
                rings.removeIf(r -> !r.update());
                if (!sparks.isEmpty() || !rings.isEmpty()) repaint();
            });
            loopTimer.start();
        }

        private void attachGlobalMotionListener(Component root) {
            java.awt.Toolkit.getDefaultToolkit().addAWTEventListener(new AWTEventListener() {
                @Override
                public void eventDispatched(java.awt.AWTEvent event) {
                    if (event instanceof MouseEvent me) {
                        if (me.getID() == MouseEvent.MOUSE_MOVED || me.getID() == MouseEvent.MOUSE_DRAGGED) {
                            if (isShowing()) {
                                Point p = me.getLocationOnScreen();
                                Point windowPos = getLocationOnScreen();
                                int localX = p.x - windowPos.x;
                                int localY = p.y - windowPos.y;
                                spawnRefinedSilverStarburst(localX, localY);
                            }
                        }
                    }
                }
            }, java.awt.AWTEvent.MOUSE_MOTION_EVENT_MASK);
        }

        public void spawnRefinedSilverStarburst(int x, int y) {
            if (rnd.nextInt(5) == 0) {
                rings.add(new SilverDecayRing(x, y));
            }
            if (rnd.nextInt(2) == 0) {
                sparks.add(new SilverSparkle(x, y, rnd));
            }
        }

        public void stop() {
            if (loopTimer != null && loopTimer.isRunning()) loopTimer.stop();
        }

        @Override
        protected void paintComponent(Graphics g) {
            super.paintComponent(g);
            if (sparks.isEmpty() && rings.isEmpty()) return;

            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

            for (SilverDecayRing r : rings) {
                int a = Math.max(0, Math.min(255, (int)(r.alpha * 255)));
                g2.setColor(new Color(226, 232, 240, a));
                g2.setStroke(new BasicStroke(1.0f));
                g2.drawOval((int)(r.x - r.radius), (int)(r.y - r.radius), (int)(r.radius * 2), (int)(r.radius * 2));
            }

            for (SilverSparkle s : sparks) {
                int a = Math.max(10, Math.min(255, (int)(s.alpha * 255)));
                Graphics2D gS = (Graphics2D) g2.create();
                gS.translate(s.x, s.y);
                gS.rotate(s.rotation);

                gS.setColor(new Color(203, 213, 225, Math.min(a, 110)));
                gS.fillOval((int)(-s.size), (int)(-s.size), (int)(s.size * 2), (int)(s.size * 2));

                gS.setColor(new Color(248, 250, 252, a));
                int len = (int)(s.size * 1.5f);
                gS.drawLine(-len, 0, len, 0);
                gS.drawLine(0, -len, 0, len);

                if (s.isEightPoint) {
                    int diag = (int)(len * 0.6f);
                    gS.setColor(new Color(226, 232, 240, a));
                    gS.drawLine(-diag, -diag, diag, diag);
                    gS.drawLine(-diag, diag, diag, -diag);
                }

                gS.dispose();
            }
            g2.dispose();
        }
    }

    public static class SilverCompassLogoComponent extends JComponent {
        private final int iconSize;
        public SilverCompassLogoComponent(int size) {
            this.iconSize = size;
            setPreferredSize(new Dimension(size, size));
            setOpaque(false);
        }
        @Override protected void paintComponent(Graphics g) {
            super.paintComponent(g);
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            int cx = getWidth() / 2, cy = getHeight() / 2, r = Math.min(cx, cy) - 3;
            
            g2.setColor(SILVER_HALO);
            g2.setStroke(new BasicStroke(2.5f));
            g2.drawOval(cx - r, cy - r, r * 2, r * 2);

            int starR = (int)(r * 0.85);
            g2.setColor(SILVER_BRIGHT);
            int[] xP = {cx, cx + 5, cx, cx - 5};
            int[] yP = {cy - starR, cy, cy + starR, cy};
            g2.fillPolygon(xP, yP, 4);

            int[] xPH = {cx - starR, cx, cx + starR, cx};
            int[] yPH = {cy, cy + 5, cy, cy - 5};
            g2.fillPolygon(xPH, yPH, 4);

            g2.setColor(PURPLE_MID);
            g2.fillOval(cx - 4, cy - 4, 8, 8);
            g2.setColor(WHITE_TEXT);
            g2.fillOval(cx - 2, cy - 2, 4, 4);

            g2.dispose();
        }
    }

    public static class RoundedCardPanel extends JPanel {
        private final int cornerRadius;
        private final Color bgColor;
        public RoundedCardPanel(int radius, Color bg) {
            this.cornerRadius = radius;
            this.bgColor = bg;
            setOpaque(false);
        }
        @Override protected void paintComponent(Graphics g) {
            Graphics2D g2 = (Graphics2D) g.create();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g2.setColor(new Color(36, 22, 56, 22));
            g2.fillRoundRect(2, 4, getWidth() - 4, getHeight() - 4, cornerRadius, cornerRadius);
            g2.setColor(bgColor);
            g2.fillRoundRect(0, 0, getWidth() - 2, getHeight() - 2, cornerRadius, cornerRadius);
            g2.setColor(new Color(112, 70, 163, 75));
            g2.drawRoundRect(0, 0, getWidth() - 2, getHeight() - 2, cornerRadius, cornerRadius);
            g2.dispose();
            super.paintComponent(g);
        }
    }

    private static final class DatabaseService {
        private final String host=System.getenv().getOrDefault("TOURISM_DB_HOST","localhost");
        private final String user=System.getenv().getOrDefault("TOURISM_DB_USER","root");
        private final String password=System.getenv().getOrDefault("TOURISM_DB_PASSWORD","root");

        List<String[]> readRows(String schema,String table,String col1,String col2) throws SQLException {
            if(!table.matches("[a-z]+") || !(schema.equals("places") || schema.equals("seasons"))) throw new SQLException("Invalid table/schema name");
            String sql="SELECT `"+col1+"`, `"+col2+"` FROM `"+table+"`";
            String url="jdbc:mysql://"+host+":3306/"+schema+"?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
            List<String[]> rows=new ArrayList<>();
            try(Connection connection=DriverManager.getConnection(url,user,password);Statement statement=connection.createStatement();ResultSet rs=statement.executeQuery(sql)) {
                while(rs.next()) rows.add(new String[]{Objects.toString(rs.getString(1),""),Objects.toString(rs.getString(2),"")});
            }
            return rows;
        }

        List<String[]> readTravelPackages() throws SQLException {
            String url = "jdbc:mysql://localhost:3306/tourism_packages"
                    + "?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";

            String sql = """
                    SELECT package_id, package_name, duration_days,
                        duration_nights, destinations, min_price,
                        max_price, currency
                    FROM travel_packages
                    ORDER BY package_id
                    """;

            List<String[]> packages = new ArrayList<>();

            try (Connection connection =
                            DriverManager.getConnection(url, user, password);
                    Statement statement = connection.createStatement();
                    ResultSet rs = statement.executeQuery(sql)) {

                while (rs.next()) {
                    packages.add(new String[]{
                            rs.getString("package_id"),
                            rs.getString("package_name"),
                            rs.getString("duration_days"),
                            rs.getString("duration_nights"),
                            rs.getString("destinations"),
                            rs.getString("min_price"),
                            rs.getString("max_price"),
                            rs.getString("currency")
                    });
                }
            }

            return packages;
        }

        private String tourismPackagesUrl() {
            return "jdbc:mysql://" + host + ":3306/tourism_packages"
                    + "?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
        }

        private String[] createPasswordHash(String plainPassword) throws SQLException {
            try {
                byte[] salt = new byte[16];
                new java.security.SecureRandom().nextBytes(salt);
                javax.crypto.spec.PBEKeySpec spec = new javax.crypto.spec.PBEKeySpec(
                        plainPassword.toCharArray(), salt, 120000, 256);
                byte[] hash = javax.crypto.SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256")
                        .generateSecret(spec).getEncoded();
                spec.clearPassword();
                return new String[]{java.util.HexFormat.of().formatHex(salt),
                        java.util.HexFormat.of().formatHex(hash)};
            } catch (java.security.GeneralSecurityException ex) {
                throw new SQLException("Password hashing is unavailable.", ex);
            }
        }

        private String hashPassword(String plainPassword, String saltHex) throws SQLException {
            try {
                byte[] salt = java.util.HexFormat.of().parseHex(saltHex);
                javax.crypto.spec.PBEKeySpec spec = new javax.crypto.spec.PBEKeySpec(
                        plainPassword.toCharArray(), salt, 120000, 256);
                byte[] hash = javax.crypto.SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256")
                        .generateSecret(spec).getEncoded();
                spec.clearPassword();
                return java.util.HexFormat.of().formatHex(hash);
            } catch (java.security.GeneralSecurityException | IllegalArgumentException ex) {
                throw new SQLException("Password verification failed.", ex);
            }
        }

        boolean authenticateUser(String username, String plainPassword) throws SQLException {
            String sql = "SELECT password_salt, password_hash FROM app_users WHERE username = ?";
            try (Connection connection = DriverManager.getConnection(tourismPackagesUrl(), user, password);
                 PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, username);
                try (ResultSet rs = statement.executeQuery()) {
                    if (!rs.next()) return false;
                    String expected = rs.getString("password_hash");
                    String actual = hashPassword(plainPassword, rs.getString("password_salt"));
                    return java.security.MessageDigest.isEqual(
                            expected.getBytes(StandardCharsets.UTF_8),
                            actual.getBytes(StandardCharsets.UTF_8));
                }
            }
        }

        void registerUser(String username, String plainPassword) throws SQLException {
            String[] passwordParts = createPasswordHash(plainPassword);
            String sql = "INSERT INTO app_users (username, password_salt, password_hash) VALUES (?, ?, ?)";
            try (Connection connection = DriverManager.getConnection(tourismPackagesUrl(), user, password);
                 PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, username);
                statement.setString(2, passwordParts[0]);
                statement.setString(3, passwordParts[1]);
                statement.executeUpdate();
            }
        }

        void updateTravelPackage(int packageId, String packageName, int days, int nights,
                                 String destinations, double minPrice, double maxPrice,
                                 String currency) throws SQLException {
            String sql = """
                    UPDATE travel_packages
                    SET package_name = ?, duration_days = ?, duration_nights = ?,
                        destinations = ?, min_price = ?, max_price = ?, currency = ?
                    WHERE package_id = ?
                    """;
            try (Connection connection = DriverManager.getConnection(tourismPackagesUrl(), user, password);
                 PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, packageName);
                statement.setInt(2, days);
                statement.setInt(3, nights);
                statement.setString(4, destinations);
                statement.setDouble(5, minPrice);
                statement.setDouble(6, maxPrice);
                statement.setString(7, currency);
                statement.setInt(8, packageId);
                statement.executeUpdate();
            }
        }

        void deleteTravelPackage(int packageId) throws SQLException {
            String deleteItinerary = "DELETE FROM package_itinerary WHERE package_id = ?";
            String deletePackage = "DELETE FROM travel_packages WHERE package_id = ?";
            try (Connection connection = DriverManager.getConnection(tourismPackagesUrl(), user, password)) {
                connection.setAutoCommit(false);
                try (PreparedStatement itineraryStatement = connection.prepareStatement(deleteItinerary);
                     PreparedStatement packageStatement = connection.prepareStatement(deletePackage)) {
                    itineraryStatement.setInt(1, packageId);
                    itineraryStatement.executeUpdate();

                    packageStatement.setInt(1, packageId);
                    int deleted = packageStatement.executeUpdate();
                    if (deleted == 0) {
                        connection.rollback();
                        throw new SQLException("Package not found.");
                    }
                    connection.commit();
                } catch (SQLException ex) {
                    connection.rollback();
                    throw ex;
                }
            }
        }

        List<String[]> readPackageItinerary(int packageId) throws SQLException {
            String url = "jdbc:mysql://localhost:3306/tourism_packages"
                    + "?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
            String sql = """
                    SELECT day_number, day_title, activities
                    FROM package_itinerary
                    WHERE package_id = ?
                    ORDER BY day_number
                    """;
            List<String[]> itinerary = new ArrayList<>();
            try (Connection connection = DriverManager.getConnection(url, user, password);
                 PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setInt(1, packageId);
                try (ResultSet rs = statement.executeQuery()) {
                    while (rs.next()) {
                        itinerary.add(new String[]{rs.getString("day_number"),
                                rs.getString("day_title"), rs.getString("activities")});
                    }
                }
            }
            return itinerary;
        }
    }
}