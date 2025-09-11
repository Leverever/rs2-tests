using Microsoft.EntityFrameworkCore;

namespace eCommerce.Services.Database
{
    public class eCommerceDbContext : DbContext
    {
        public eCommerceDbContext(DbContextOptions<eCommerceDbContext> options) : base(options)
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Role> Roles { get; set; }
        public DbSet<UserRole> UserRoles { get; set; }
        public DbSet<Product> Products { get; set; }
        public DbSet<Asset> Assets { get; set; }
        public DbSet<Category> Categories { get; set; }
        public DbSet<ProductCategory> ProductCategories { get; set; }
        public DbSet<Order> Orders { get; set; }
        public DbSet<OrderItem> OrderItems { get; set; }
        public DbSet<ProductReview> ProductReviews { get; set; }
        public DbSet<Cart> Carts { get; set; }
        public DbSet<CartItem> CartItems { get; set; }
        public DbSet<ProductType> ProductTypes { get; set; }
        public DbSet<UnitOfMeasure> UnitsOfMeasure { get; set; }
        public DbSet<Challenge14072025> Challenges { get; set; }
        public DbSet<ChallengeReward14072025> Rewards { get; set; }
        public DbSet<UserChallenge14072025> UserChallenges { get; set; }
        public DbSet<PeerChallenge14072025> PeerChallenges { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<Challenge14072025>().HasData(
                new Challenge14072025()
                {
                    Id = 1,
                    Name = "Proèitaj knjigu",
                    Type = eCommerce.Model.ChallengeType.Educational,
                    SuccessRule = 10
                },
                new Challenge14072025()
                {
                    Id = 2,
                    Name = "Pokušaj istrèati 5km",
                    Type = eCommerce.Model.ChallengeType.Physical,
                    SuccessRule = 5
                },
                new Challenge14072025()
                {
                    Id = 3,
                    Name = "Napiši blog",
                    Type = eCommerce.Model.ChallengeType.Social,
                    SuccessRule = 10
                }
            );

            modelBuilder.Entity<ChallengeReward14072025>().HasData(
                new ChallengeReward14072025()
                {
                    Id = 1,
                    ChallengeId = 1,
                    Criteria = 1,
                    RewardType = "Bodovi",
                    Name = "Bookworm"
                },
                new ChallengeReward14072025()
                {
                    Id = 2,
                    ChallengeId = 3,
                    Criteria = 5,
                    RewardType = "Digitalni Badge",
                    Name = "Influencer"
                }
            );

            // Configure PeerChallenge relationships explicitly
            modelBuilder.Entity<PeerChallenge14072025>()
                .HasOne(pc => pc.Challenger)
                .WithMany()
                .HasForeignKey(pc => pc.ChallengerId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<PeerChallenge14072025>()
                .HasOne(pc => pc.Challenged)
                .WithMany()
                .HasForeignKey(pc => pc.ChallengedId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<PeerChallenge14072025>()
                .HasOne(pc => pc.Challenge)
                .WithMany()
                .HasForeignKey(pc => pc.ChallengeId)
                .OnDelete(DeleteBehavior.Restrict);

            // Configure User entity
            modelBuilder.Entity<User>()
                .HasIndex(u => u.Email)
                .IsUnique();

            modelBuilder.Entity<User>()
                .HasIndex(u => u.Username)
                .IsUnique();
                
            // Configure Product entity
            modelBuilder.Entity<Product>()
                .HasIndex(p => p.Name);
                
            modelBuilder.Entity<Product>()
                .HasIndex(p => p.SKU)
                .IsUnique()
                .HasFilter("[SKU] IS NOT NULL");
                
            // Configure Product-Asset relationship
            modelBuilder.Entity<Product>()
                .HasMany(p => p.Assets)
                .WithOne(a => a.Product)
                .HasForeignKey(a => a.ProductId)
                .OnDelete(DeleteBehavior.Cascade);
                
            // Configure Category hierarchy
            modelBuilder.Entity<Category>()
                .HasMany(c => c.ChildCategories)
                .WithOne(c => c.ParentCategory)
                .HasForeignKey(c => c.ParentCategoryId)
                .OnDelete(DeleteBehavior.Restrict)
                .IsRequired(false);
                
            // Configure ProductCategory join entity
            modelBuilder.Entity<ProductCategory>()
                .HasOne(pc => pc.Product)
                .WithMany(p => p.ProductCategories)
                .HasForeignKey(pc => pc.ProductId);
                
            modelBuilder.Entity<ProductCategory>()
                .HasOne(pc => pc.Category)
                .WithMany(c => c.ProductCategories)
                .HasForeignKey(pc => pc.CategoryId);
                
            // Configure Order-OrderItem relationship
            modelBuilder.Entity<Order>()
                .HasMany(o => o.OrderItems)
                .WithOne(oi => oi.Order)
                .HasForeignKey(oi => oi.OrderId)
                .OnDelete(DeleteBehavior.Cascade);
                
            // Configure User-Order relationship
            modelBuilder.Entity<User>()
                .HasMany<Order>()
                .WithOne(o => o.User)
                .HasForeignKey(o => o.UserId)
                .OnDelete(DeleteBehavior.Restrict);
                
            // Configure User-ProductReview relationship
            modelBuilder.Entity<User>()
                .HasMany<ProductReview>()
                .WithOne(r => r.User)
                .HasForeignKey(r => r.UserId)
                .OnDelete(DeleteBehavior.Restrict);
                
            // Configure Product-ProductReview relationship
            modelBuilder.Entity<Product>()
                .HasMany(p => p.Reviews)
                .WithOne(r => r.Product)
                .HasForeignKey(r => r.ProductId)
                .OnDelete(DeleteBehavior.Cascade);
                
            // Configure User-Cart relationship
            modelBuilder.Entity<User>()
                .HasMany<Cart>()
                .WithOne(c => c.User)
                .HasForeignKey(c => c.UserId)
                .OnDelete(DeleteBehavior.Cascade);
                
            // Configure Cart-CartItem relationship
            modelBuilder.Entity<Cart>()
                .HasMany(c => c.CartItems)
                .WithOne(ci => ci.Cart)
                .HasForeignKey(ci => ci.CartId)
                .OnDelete(DeleteBehavior.Cascade);
                
            // Configure Product-CartItem relationship
            modelBuilder.Entity<Product>()
                .HasMany(p => p.CartItems)
                .WithOne(ci => ci.Product)
                .HasForeignKey(ci => ci.ProductId)
                .OnDelete(DeleteBehavior.Restrict);
                
            // Configure Product-OrderItem relationship
            modelBuilder.Entity<Product>()
                .HasMany(p => p.OrderItems)
                .WithOne(oi => oi.Product)
                .HasForeignKey(oi => oi.ProductId)
                .OnDelete(DeleteBehavior.Restrict);
                
            // Configure ProductType-Product relationship
            modelBuilder.Entity<ProductType>()
                .HasMany(pt => pt.Products)
                .WithOne(p => p.ProductType)
                .HasForeignKey(p => p.ProductTypeId)
                .OnDelete(DeleteBehavior.SetNull)
                .IsRequired(false);
                
            // Configure UnitOfMeasure-Product relationship
            modelBuilder.Entity<UnitOfMeasure>()
                .HasMany(u => u.Products)
                .WithOne(p => p.UnitOfMeasure)
                .HasForeignKey(p => p.UnitOfMeasureId)
                .OnDelete(DeleteBehavior.SetNull)
                .IsRequired(false);
                
            // Configure indexes for the new entities
            modelBuilder.Entity<ProductType>()
                .HasIndex(pt => pt.Name)
                .IsUnique();
                
            modelBuilder.Entity<UnitOfMeasure>()
                .HasIndex(u => u.Name)
                .IsUnique();
                
            modelBuilder.Entity<UnitOfMeasure>()
                .HasIndex(u => u.Abbreviation)
                .IsUnique();

            // Configure Role entity
            modelBuilder.Entity<Role>()
                .HasIndex(r => r.Name)
                .IsUnique();

            // Configure UserRole join entity
            modelBuilder.Entity<UserRole>()
                .HasOne(ur => ur.User)
                .WithMany(u => u.UserRoles)
                .HasForeignKey(ur => ur.UserId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<UserRole>()
                .HasOne(ur => ur.Role)
                .WithMany(r => r.UserRoles)
                .HasForeignKey(ur => ur.RoleId)
                .OnDelete(DeleteBehavior.Cascade);

            // Create a unique constraint on UserId and RoleId
            modelBuilder.Entity<UserRole>()
                .HasIndex(ur => new { ur.UserId, ur.RoleId })
                .IsUnique();
        }
    }
}