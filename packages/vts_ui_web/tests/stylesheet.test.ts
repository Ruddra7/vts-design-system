import { describe, it, expect } from 'vitest';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const pkgRoot = path.resolve(__dirname, '..');

describe('Canonical VTS Stylesheet Suite', () => {
  it('exposes styles.css in package.json exports and files', () => {
    const pkgPath = path.resolve(pkgRoot, 'package.json');
    const pkg = JSON.parse(fs.readFileSync(pkgPath, 'utf-8'));

    expect(pkg.version).toBe('1.0.2');
    expect(pkg.exports['./styles.css']).toBe('./dist/styles.css');
    expect(pkg.style).toBe('./dist/styles.css');
    expect(pkg.files).toContain('dist');
  });

  it('contains all canonical tokens and component styling rules in source stylesheet', () => {
    const cssPath = path.resolve(pkgRoot, 'src/styles/index.css');
    expect(fs.existsSync(cssPath)).toBe(true);

    const css = fs.readFileSync(cssPath, 'utf-8');

    // Token contracts
    expect(css).toContain('--vts-color-action-primary:');
    expect(css).toContain('--vts-color-action-primary-hover:');
    expect(css).toContain('--vts-color-action-primary-active:');
    expect(css).toContain('--vts-color-action-primary-soft:');
    expect(css).toContain('--vts-color-content-on-primary:');
    expect(css).toContain('--vts-color-content-on-primary-soft:');
    expect(css).toContain('--vts-color-status-info: #0284C7');

    // Required component classes
    expect(css).toContain('.btn');
    expect(css).toContain('.btn-primary');
    expect(css).toContain('.btn-secondary');
    expect(css).toContain('.btn-icon');
    expect(css).toContain('.badge');
    expect(css).toContain('.badge-neutral');
    expect(css).toContain('.badge-success');
    expect(css).toContain('.badge-warning');
    expect(css).toContain('.badge-danger');
    expect(css).toContain('.card');
    expect(css).toContain('.stat-card');
    expect(css).toContain('.page-title');
    expect(css).toContain('.modal-content');
    expect(css).toContain('.modal-overlay');
    expect(css).toContain('.empty-state');
    expect(css).toContain('.vts-loading-state');
    expect(css).toContain('.vts-pagination');
    expect(css).toContain('.vts-search-input');
    expect(css).toContain('.vts-custom-select-trigger');
    expect(css).toContain('.input-field');
    expect(css).toContain('.vts-table');
    expect(css).toContain('.table-container');

    // State selectors
    expect(css).toContain(':focus-visible');
    expect(css).toContain(':disabled');
    expect(css).toContain('.is-loading');
  });

  it('generates dist/styles.css during package build', () => {
    const distCssPath = path.resolve(pkgRoot, 'dist/styles.css');
    expect(fs.existsSync(distCssPath)).toBe(true);

    const distCss = fs.readFileSync(distCssPath, 'utf-8');
    expect(distCss.length).toBeGreaterThan(10000);
    expect(distCss).toContain('--vts-color-action-primary');
    expect(distCss).toContain('.btn-primary');
  });

  describe('Fix 1: Spinner Animation Contract', () => {
    it('provides reusable .animate-spin rule utilizing @keyframes vts-spin for standalone consumers', () => {
      const cssPath = path.resolve(pkgRoot, 'src/styles/index.css');
      const css = fs.readFileSync(cssPath, 'utf-8');

      // Verify @keyframes definition exists
      expect(css).toMatch(/@keyframes\s+vts-spin\s*\{/);

      // Verify .animate-spin is grouped with spinner classes and uses vts-spin
      expect(css).toMatch(/\.animate-spin[\s\S]*?animation:\s*vts-spin/);
      expect(css).toContain('.animate-spin');
      expect(css).toContain('.btn-spinner');
      expect(css).toContain('.vts-spinner');

      // Verify component contract: IconButton and VtsFileUpload rely on .animate-spin
      const iconButtonSrc = fs.readFileSync(path.resolve(pkgRoot, 'src/components/IconButton.tsx'), 'utf-8');
      const fileUploadSrc = fs.readFileSync(path.resolve(pkgRoot, 'src/components/VtsFileUpload.tsx'), 'utf-8');

      expect(iconButtonSrc).toContain('animate-spin');
      expect(fileUploadSrc).toContain('animate-spin');
    });
  });

  describe('Fix 2: VtsRadioGroup Layout Contract', () => {
    it('defines fieldset reset, legend, and options layout with orientation support', () => {
      const cssPath = path.resolve(pkgRoot, 'src/styles/index.css');
      const css = fs.readFileSync(cssPath, 'utf-8');

      // Verify VtsRadioGroup source component classes exist in source
      const radioGroupSrc = fs.readFileSync(path.resolve(pkgRoot, 'src/components/VtsRadioGroup.tsx'), 'utf-8');
      expect(radioGroupSrc).toContain('vts-radio-group');
      expect(radioGroupSrc).toContain('vts-radio-group--horizontal');
      expect(radioGroupSrc).toContain('vts-radio-group-legend');
      expect(radioGroupSrc).toContain('vts-radio-group-options');
      expect(radioGroupSrc).toContain('vts-radio-group-error');

      // Verify CSS selectors exist
      expect(css).toContain('.vts-radio-group');
      expect(css).toContain('.vts-radio-group-legend');
      expect(css).toContain('.vts-radio-group-options');
      expect(css).toContain('.vts-radio-group--horizontal .vts-radio-group-options');
      expect(css).toContain('.vts-radio-group-error');

      // Verify layout behavior
      expect(css).toMatch(/\.vts-radio-group\s*\{[\s\S]*?border:\s*none/);
      expect(css).toMatch(/\.vts-radio-group--horizontal\s+\.vts-radio-group-options\s*\{[\s\S]*?flex-direction:\s*row/);
    });
  });

  describe('Fix 3: VtsFileUpload Root & Trigger Contract', () => {
    it('styles root .vts-file-upload and .vts-file-upload-trigger-btn matching component markup', () => {
      const cssPath = path.resolve(pkgRoot, 'src/styles/index.css');
      const css = fs.readFileSync(cssPath, 'utf-8');

      // Verify VtsFileUpload source component classes and dynamic modifiers
      const fileUploadSrc = fs.readFileSync(path.resolve(pkgRoot, 'src/components/VtsFileUpload.tsx'), 'utf-8');
      expect(fileUploadSrc).toContain("'vts-file-upload'");
      expect(fileUploadSrc).toContain('vts-file-upload-trigger-btn');
      expect(fileUploadSrc).toContain('vts-file-upload--${variant}');
      expect(fileUploadSrc).toContain('vts-file-upload--dragover');

      // Verify CSS selectors exist
      expect(css).toContain('.vts-file-upload');
      expect(css).toContain('.vts-file-upload-trigger-btn');
      expect(css).toContain('.vts-file-upload--dropzone');
      expect(css).toContain('.vts-file-upload--dragover');
      expect(css).toContain('.vts-file-upload-retry-btn');
      expect(css).toContain('.vts-file-upload-change-btn');

      // Verify button attributes
      expect(css).toMatch(/\.vts-file-upload-trigger-btn[\s\S]*?cursor:\s*pointer/);
      expect(css).toMatch(/\.vts-file-upload-trigger-btn[\s\S]*?display:\s*inline-flex/);
      expect(css).toMatch(/\.vts-file-upload-trigger-btn:focus-visible/);
    });
  });
});

