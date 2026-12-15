export interface NavItem {
  label: string;
  href: string;
  hasDropdown?: boolean;
  subItems?: { label: string; desc: string; href: string }[];
}

export const NAV_ITEMS: NavItem[] = [
  {
    label: 'Home',
    href: '#home',
    hasDropdown: false,
  },
  {
    label: 'About',
    href: '#about',
    hasDropdown: false,
  },
  {
    label: 'Products',
    href: '#shop-section',
    hasDropdown: true,
    subItems: [
      { label: 'Furniture', desc: 'Living, Dining, Bedroom & Workspace Architecture', href: '#shop-section' },
      { label: 'Electronics', desc: 'Acoustics, Cinema OLED, Smart Ambient Lighting & Climate', href: '#shop-section' },
    ],
  },
  {
    label: 'Reviews',
    href: '#reviews',
    hasDropdown: false,
  },
  {
    label: 'Contact',
    href: '#contact',
    hasDropdown: false,
  },
];

export function getNavItemByLabel(label: string): NavItem | undefined {
  return NAV_ITEMS.find((item) => item.label.toLowerCase() === label.toLowerCase());
}
