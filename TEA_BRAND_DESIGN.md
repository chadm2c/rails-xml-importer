# Artisanal Tea Brand Homepage - Design Documentation

## Design Philosophy

This homepage embodies the essence of a high-end artisanal tea brand through sophisticated typography, a harmonious color palette, elegant layouts, and refined visual details. The design creates a calm, luxurious, and natural atmosphere that reflects the premium quality of the products.

---

## 1. Typography

### Font Pairing

**Headings: Playfair Display (Serif)**
- **Why chosen**: Playfair Display is an elegant, high-contrast serif font inspired by 18th-century European typefaces. It brings a sense of sophistication, tradition, and luxury—perfect for a premium tea brand that values heritage and craftsmanship.
- **Usage**: All major headings (H1, H2, H3), section titles, and testimonial quotes
- **Characteristics**: 
  - Classic, refined appearance
  - Excellent readability at large sizes
  - Creates visual hierarchy and elegance
  - Evokes a sense of timeless quality

**Body Text: Inter (Sans-Serif)**
- **Why chosen**: Inter is a modern, highly legible sans-serif font designed specifically for screens. It provides excellent readability and a clean, contemporary feel that balances the ornate serif headings.
- **Usage**: All body text, descriptions, navigation, and UI elements
- **Characteristics**:
  - Optimized for digital reading
  - Clean and uncluttered
  - Professional yet approachable
  - Excellent readability at all sizes

**Pairing Rationale**: The combination of a classic serif with a modern sans-serif creates a perfect balance—the serif adds elegance and tradition, while the sans-serif ensures clarity and accessibility. This pairing reflects the brand's dual nature: honoring traditional tea-making while embracing modern presentation.

---

## 2. Color Palette

### Primary Colors

**Sage Green (#87A96B)**
- **Purpose**: Primary brand color, representing nature, tranquility, and the organic essence of tea
- **Usage**: Main call-to-action buttons, accents, borders, and highlights
- **Psychology**: Evokes calm, growth, and natural wellness—core values of a tea brand

**Sage Green Variations**:
- Dark (#6B8554): Hover states, depth
- Light (#A8C088): Subtle backgrounds, soft accents

**Warm Terracotta (#C97D60)**
- **Purpose**: Secondary color, complementing the sage green
- **Usage**: Supporting elements, gradients, and visual interest
- **Psychology**: Adds warmth and earthiness, connecting to the natural origins of tea

### Neutral Palette

**Cream (#F5F1E8)**
- **Purpose**: Primary background for content sections
- **Usage**: Section backgrounds, card backgrounds
- **Effect**: Creates warmth and softness, avoiding stark white

**Warm White (#FAF8F3)**
- **Purpose**: Main page background
- **Usage**: Overall page background
- **Effect**: Subtle warmth that feels inviting and natural

**Charcoal (#2C2C2C)**
- **Purpose**: Primary text color
- **Usage**: Headings and body text
- **Effect**: High contrast for readability while maintaining elegance

**Soft Gray (#6B6B6B)**
- **Purpose**: Secondary text color
- **Usage**: Descriptions, subtitles, supporting text
- **Effect**: Reduces visual weight while maintaining readability

### Accent Color

**Accent Gold (#D4AF37)**
- **Purpose**: Special emphasis and premium indicators
- **Usage**: Star ratings, special highlights
- **Effect**: Adds luxury and premium quality signals

**Color Harmony Rationale**: The muted, earthy palette (sage green and terracotta) creates a natural, calming atmosphere. The soft neutrals (cream and warm white) provide a luxurious, non-sterile backdrop. The single accent color (gold) draws attention to key elements without overwhelming the serene aesthetic.

---

## 3. Layout Structure

### Hero Section
- **Large Product Photography**: Full-width hero image (600px height) showcasing tea products
- **Introductory Text**: Compelling headline and descriptive paragraph
- **Prominent CTA**: "Explore Blends" button with elegant styling and hover effects
- **Layout**: Two-column grid (text left, image right) on desktop; stacked on mobile

### Our Story Section
- **Background**: Cream-colored section with subtle gradient divider
- **Layout**: Two-column grid with story text and supporting imagery
- **Typography**: Large serif heading, readable body text with generous line-height
- **Visual Element**: Elegant border accent at the top

### Featured Collections
- **Grid Layout**: Three-column responsive grid (stacks on mobile)
- **Card Design**: White cards with subtle shadows and hover effects
- **Content**: Image, title, description, and collection link
- **Interaction**: Cards lift on hover with enhanced shadow

### Testimonials Carousel
- **Centered Design**: Maximum width of 900px for optimal reading
- **Card Style**: White card with top border accent in sage green
- **Elements**: Star rating, quote, author name, and location
- **Typography**: Italic serif for quotes, clean sans-serif for attribution

---

## 4. Visual Polish & Design Details

### Whitespace
- **Generous Padding**: Sections have 6rem (96px) vertical padding
- **Content Spacing**: Comfortable gaps between elements (2.5rem between cards, 4rem between sections)
- **Line Height**: 1.7-1.9 for body text ensures comfortable reading
- **Purpose**: Creates breathing room, luxury feel, and prevents visual clutter

### Borders & Dividers
- **Elegant Dividers**: Gradient lines that fade from transparent to color and back
- **Card Borders**: Subtle 1px borders with low-opacity sage green
- **Section Accents**: Top border accents using gradient lines
- **Effect**: Adds sophistication without heaviness

### Shadows & Depth
- **Card Shadows**: Soft, layered shadows (0 4px 20px rgba(0,0,0,0.08))
- **Hover Elevation**: Cards lift with enhanced shadows on interaction
- **Hero Image Shadow**: Deep shadow (0 20px 60px) for dramatic depth
- **Purpose**: Creates visual hierarchy and adds dimension without harshness

### Gradients
- **Background Gradients**: Subtle cream-to-warm-white gradients
- **Overlay Gradients**: Soft color overlays on images (sage green to terracotta)
- **Button Gradients**: Solid colors with hover state transitions
- **Effect**: Adds depth and visual interest while maintaining elegance

### Overall Mood
- **Calm**: Achieved through muted colors, generous spacing, and soft transitions
- **Luxurious**: Created with premium typography, refined details, and elegant shadows
- **Natural**: Evoked through earthy colors, organic imagery suggestions, and warm tones

---

## 5. Responsive Design

- **Mobile-First**: Design scales gracefully from mobile to desktop
- **Breakpoints**: Optimized for tablets (768px) and mobile devices
- **Grid Adaptations**: Multi-column grids stack on smaller screens
- **Typography Scaling**: Uses clamp() for fluid typography
- **Touch-Friendly**: Adequate button sizes and spacing for mobile interaction

---

## 6. Accessibility Considerations

- **Color Contrast**: All text meets WCAG AA standards
- **Readable Font Sizes**: Minimum 16px for body text
- **Focus States**: Interactive elements have clear focus indicators
- **Semantic HTML**: Proper heading hierarchy and landmark elements

---

## Technical Implementation

- **Custom CSS**: Embedded styles in the view for this specific page
- **Google Fonts**: Playfair Display and Inter loaded via CDN
- **CSS Variables**: Color palette defined as CSS custom properties
- **Modern CSS**: Uses Grid, Flexbox, and CSS custom properties
- **No JavaScript Required**: Pure CSS implementation for simplicity

---

## View the Design

Visit: `/tea_brand/home` to see the homepage in action.

