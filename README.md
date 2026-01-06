# Form Builder

A minimal viable prototype (MVP) of a Google Forms-like application built with Ruby on Rails 8.x. This application allows users to create dynamic forms with multiple field types, fill them out, and view submissions.

## Technology Stack

### Backend
- **Ruby on Rails 8.x** - Web application framework
- **SQLite** - Database (development)
- **Ruby 3.x** - Programming language

### Frontend
- **TailwindCSS** - Utility-first CSS framework for styling
- **Flowbite** - Component library (setup for future development, not extensively used yet)
- **Stimulus.js** - JavaScript framework for progressive enhancement
- **ViewComponent** - Component-based architecture for views
- **Importmap** - JavaScript module management

### Development Tools
- **Rails ERD** - Entity-Relationship Diagram generation
- **Turbo** - SPA-like page navigation

## Database Schema

See erd.pdf for more information

## Getting Started

### Prerequisites
- Docker & Docker Compose
- VSCode with Dev Containers extension (recommended)

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd form_builder
```

2. Start the application
```bash
docker-compose up
```

The application will be available at `http://localhost:3000`

## Important Commands

### Development

**Start development server:**
```bash
bin/rails restart
```

**Build Tailwind CSS (verbose mode):**
```bash
rails tailwindcss:build[verbose]
```

**Generate ERD diagram:**
```bash
bin/rails erd
```

### Database

**Run migrations:**
```bash
rails db:migrate
```

**Reset database:**
```bash
rails db:reset
```

**Seed database:**
```bash
rails db:seed
```

### Testing

**Run test suite:**
```bash
rails test
```

**Run system tests:**
```bash
rails test:system
```

## Development Notes

### Flowbite Setup
Flowbite is installed and configured for future use but not extensively utilized in the current MVP. This provides a foundation for rapid UI development when adding new features.

### Component System
The application uses ViewComponents for consistent, reusable UI elements:
- `BadgeComponent` - Status and count displays
- `ButtonComponent` - Styled buttons with variants (primary, secondary, gray)
- `CardComponent` - Content containers with optional hover effects
- `InputComponent` - Form inputs with labels and validation
- etc...

### Stimulus Controllers
- `form_builder_controller.js` - Handles dynamic field and option management
