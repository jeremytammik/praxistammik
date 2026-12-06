# Deployment & Migration Guide

## Overview

This guide explains how to deploy the improved Hugo version and transition from the Squarespace site to the new and improved Hugo-based Praxis Tammik website.

## Current Status

- **Hugo Site**: Living on GitHub Pages at `jeremytammik.github.io/praxistammik/`
- **Squarespace Site**: Currently primary at `psychotherapie-tammik.de/`
- **GitHub Repository**: `jeremytammik/praxistammik`

## Pre-Deployment Checklist

### Content Verification
- [ ] All content pages render correctly
- [ ] All links work properly
- [ ] All images display correctly
- [ ] Mobile responsiveness verified
- [ ] Dark mode tested and working
- [ ] Navigation works on all pages
- [ ] Contact information is accurate
- [ ] Team profiles display well

### Design Review
- [ ] Light mode appearance approved
- [ ] Dark mode appearance approved
- [ ] Mobile layout approved
- [ ] Desktop layout approved
- [ ] Header/Footer styling approved
- [ ] Service cards display well
- [ ] Team profile cards look good
- [ ] All typography is readable

### Technical Verification
- [ ] CSS loads correctly
- [ ] Google Fonts load properly
- [ ] No console errors
- [ ] All images optimized
- [ ] Page load performance acceptable
- [ ] SEO meta tags present
- [ ] Canonical URLs correct
- [ ] RSS feed working (if applicable)

## Deployment Steps

### 1. Build Hugo Site

```bash
cd /path/to/praxistammik
hugo --minify
```

This generates the `public/` directory with the production-ready site.

### 2. Verify Build Output

```bash
# Check that public directory exists and contains files
ls -la public/

# Key files to verify:
# - index.html (homepage)
# - css/custom.css (new styling)
# - css/styles.css (theme styling)
# - psychotherapie-bonn.html
# - team.html
# - kontakt.html
# - etc.
```

### 3. Test Locally

```bash
# Serve locally to test
hugo server

# Browse to http://localhost:1313/praxistammik/
# Test all pages and functionality
```

### 4. Commit Changes

```bash
git add .
git commit -m "Design improvements complete - ready for deployment"
git push origin main
```

### 5. GitHub Pages Deployment

The site automatically deploys via GitHub Actions when you push to the `main` branch.

**Check deployment status:**
1. Go to: `https://github.com/jeremytammik/praxistammik`
2. Click "Actions" tab
3. Check the latest workflow run
4. Verify "Build and Deploy" workflow succeeds

**Site will be available at:**
- `https://jeremytammik.github.io/praxistammik/`

## Domain Configuration (Optional)

### If switching `psychotherapie-tammik.de` to Hugo site:

#### Option A: DNS to GitHub Pages

1. **Update DNS records** at domain registrar:
   ```
   # Remove current Squarespace CNAME/A records
   
   # Add GitHub Pages records:
   A Record: psychotherapie-tammik.de → GitHub Pages IP
   CNAME Record: www.psychotherapie-tammik.de → jeremytammik.github.io
   ```

2. **Configure GitHub Pages settings:**
   - Go to repository Settings → Pages
   - Set custom domain to: `psychotherapie-tammik.de`
   - Enable HTTPS enforcement
   - Wait for DNS verification

3. **Verify deployment:**
   - Test: `https://psychotherapie-tammik.de/`
   - Should show improved Hugo site

#### Option B: Keep separate during trial period

- Hugo site stays at: `jeremytammik.github.io/praxistammik/`
- Squarespace stays at: `psychotherapie-tammik.de/`
- Test improvements before final switch
- Recommended for validation

### HTTPS Certificate

GitHub Pages automatically provides HTTPS with Let's Encrypt for `github.io` subdomains.

For custom domain, once configured:
- Wait for DNS to propagate (can take up to 48 hours)
- GitHub Pages auto-provisions SSL certificate
- Enable HTTPS enforcement in repo settings

## Verification After Deployment

### Automated Checks

```bash
# Check site is accessible
curl -I https://jeremytammik.github.io/praxistammik/

# Should return: HTTP/2 200
```

### Manual Testing

1. **Homepage**
   - [ ] Title displays correctly
   - [ ] Hero section shows well
   - [ ] Service cards display in grid
   - [ ] Images load properly
   - [ ] Mobile layout works

2. **Team Page**
   - [ ] Both team members display
   - [ ] Images show with correct styling
   - [ ] Text is readable
   - [ ] Layout responsive

3. **Service Pages**
   - [ ] Psychotherapie page loads
   - [ ] EMDR page loads
   - [ ] Gruppentherapie page loads
   - [ ] ADHS-Diagnostik page loads
   - [ ] All content displays correctly

4. **Contact Page**
   - [ ] Contact info displays
   - [ ] Phone links work (tel:)
   - [ ] Email links work (mailto:)
   - [ ] Address information clear

5. **Responsiveness**
   - [ ] Desktop (1920px): Perfect layout
   - [ ] Tablet (768px): Proper scaling
   - [ ] Mobile (375px): Readable, all content
   - [ ] Mobile (414px): iPhone sized

6. **Dark Mode**
   - [ ] Colors appropriate
   - [ ] Text readable
   - [ ] All elements visible
   - [ ] No contrast issues

## Rollback Plan

If issues arise, reverting is simple:

### Quick Rollback

```bash
# Revert last commit
git reset --hard HEAD~1
git push origin main --force

# Or switch back to Squarespace while fixing Hugo version
# Update DNS to point to Squarespace again
```

### Keep Backups

- Squarespace site remains accessible during trial
- Previous Hugo build still in Git history
- DNS can be switched quickly if needed

## Post-Deployment Tasks

### 1. Update Navigation Links

If switching domains, update any hardcoded links:
- Internal website links
- Email signatures
- Business cards
- Social media profiles

### 2. Update SEO

```yaml
# Check/update in hugo.toml:
baseURL = 'https://psychotherapie-tammik.de/'  # if using custom domain
```

### 3. Set Up Analytics

- Add Google Analytics ID (if desired)
- Add meta tags for verification
- Set up search console

### 4. Notify Users

- Update business website
- Update social media
- Inform staff of change
- Consider soft launch announcement

### 5. Monitor Performance

- Check site speed with PageSpeed Insights
- Monitor uptime
- Check error logs
- Track user behavior

## Maintenance Going Forward

### Regular Tasks

- **Monthly**: Check site functionality
- **Quarterly**: Review analytics
- **As needed**: Update content

### Content Updates

To update content:

```bash
# Edit markdown files in content/
vim content/psychotherapie-bonn.md

# Or edit images/assets in static/
cp new-image.jpg static/images/

# Build and deploy
hugo --minify
git add .
git commit -m "Update content: [description]"
git push origin main
```

### Theme Updates

The site uses the "quint" Hugo theme as a submodule:

```bash
# Check for theme updates
cd themes/quint
git fetch
git log --oneline -5

# Update if desired
git pull origin main
cd ..

# Commit theme update
git add themes/quint
git commit -m "Update theme: [description]"
git push origin main
```

## Troubleshooting

### Site not loading

1. Check GitHub Actions build status
2. Verify DNS configuration
3. Clear browser cache
4. Check for console errors
5. Verify Hugo build succeeded locally

### Styling issues

1. Hard refresh browser (Ctrl+Shift+R or Cmd+Shift+R)
2. Check if CSS files load in Network tab
3. Verify Google Fonts loading
4. Check browser console for errors

### Content not updating

1. Verify markdown changes saved
2. Check Hugo build output
3. Push changes to GitHub
4. Wait for GitHub Actions to complete
5. Clear browser cache and reload

### Mobile layout broken

1. Test in different browsers
2. Check viewport meta tag
3. Verify media queries in CSS
4. Test with browser dev tools

## Success Criteria

The new Hugo site is successfully deployed when:

✓ All pages load without errors
✓ Design looks professional and polished
✓ Mobile experience is excellent
✓ Dark mode works correctly
✓ All navigation works
✓ Contact information accurate
✓ Images display properly
✓ Performance is good (page load < 3s)
✓ Lina and Kristina approve appearance
✓ Ready for primary domain switch

## Next Steps

1. **Review this deployment guide with Lina**
2. **Schedule deployment timeline**
3. **Run through pre-deployment checklist**
4. **Execute deployment**
5. **Conduct verification testing**
6. **Get approval before domain switch**
7. **Optionally migrate from Squarespace to Hugo domain**

## Questions & Support

For any deployment questions:
- Check Hugo documentation: https://gohugo.io/
- Review GitHub Pages docs: https://docs.github.com/en/pages
- Consult DESIGN_IMPROVEMENTS.md for design details
- Consult BEFORE_AFTER.md for change summary
