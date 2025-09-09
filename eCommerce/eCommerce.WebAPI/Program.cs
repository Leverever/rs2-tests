using eCommerce.Services;
using eCommerce.Services.Database;
using eCommerce.Services.ProductStateMachine;
using eCommerce.Services.UserActivityStateMachine;
using eCommerce.WebAPI.Filters;
using Mapster;
using MapsterMapper;
using Microsoft.AspNetCore.Authentication;
using Microsoft.OpenApi.Models;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddTransient<IProductService, ProductService>();
builder.Services.AddTransient<IUserService, UserService>();
builder.Services.AddTransient<IProductTypeService, ProductTypeService>();
builder.Services.AddTransient<IRoleService, RoleService>();
builder.Services.AddTransient<IUnitOfMeasureService, UnitOfMeasureService>();
builder.Services.AddTransient<IUserActivityService, UserActivityService>();
builder.Services.AddTransient<IActivityService, ActivityService>();

builder.Services.AddTransient<BaseProductState>();
builder.Services.AddTransient<InitialProductState>();
builder.Services.AddTransient<DraftProductState>();
builder.Services.AddTransient<ActiveProductState>();
builder.Services.AddTransient<DeactivatedProductState>();
builder.Services.AddTransient<BaseActivityState>();
builder.Services.AddTransient<AssignedActivityState>();
builder.Services.AddTransient<InProgressActivityState>();

builder.Services.AddMapster();
// Configure database
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection") ?? "Server=localhost;Database=eCommerceDb;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True";
builder.Services.AddDatabaseServices(connectionString);
builder.Services.AddAuthentication("BasicAuthentication")
    .AddScheme<AuthenticationSchemeOptions, BasicAuthenticationHandler>("BasicAuthentication", null);


builder.Services.AddControllers(x =>
    {
        x.Filters.Add<ExceptionFilter>();
    }
);
// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.AddSecurityDefinition("BasicAuthentication", new OpenApiSecurityScheme
    {
        Name = "Authorization",
        Type = SecuritySchemeType.Http,
        Scheme = "basic",
        In = ParameterLocation.Header,
        Description = "Basic Authorization header using the Bearer scheme."
    });
    c.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme { Reference = new OpenApiReference { Type = ReferenceType.SecurityScheme, Id = "BasicAuthentication" } },
            new string[] { }
        }
    });
});


var app = builder.Build();

//Ensure database is created
using (var scope = app.Services.CreateScope())
{
var dbContext = scope.ServiceProvider.GetRequiredService<eCommerceDbContext>();
dbContext.Database.EnsureCreated();
    if (!dbContext.Roles.Any())
    {
        var roleService = scope.ServiceProvider.GetRequiredService<IRoleService>();
        await roleService.CreateAsync(new eCommerce.Model.Requests.RoleUpsertRequest()
        {
            IsActive = true,
            Name = "Admin",
            Description = "desc"
        });

        var userService = scope.ServiceProvider.GetRequiredService<IUserService>();
        await userService.CreateAsync(new eCommerce.Model.Requests.UserUpsertRequest()
        {
            IsActive = true,
            Email = "admin@admin.com",
            FirstName = "admin1",
            LastName = "admin1",
            Password = "qweasd",
            Username = "admin",
            PhoneNumber = "1234567890",
            RoleIds = new List<int> { 1 }
        });

        await userService.CreateAsync(new eCommerce.Model.Requests.UserUpsertRequest()
        {
            IsActive = true,
            Email = "admin@admin1.com",
            FirstName = "admin2",
            LastName = "admin2",
            Password = "qweasd",
            Username = "user",
            PhoneNumber = "1234567890",
            RoleIds = new List<int> { 1 }
        });
    }

    if(!dbContext.Activities.Any())
    {
        dbContext.Activities.AddRange(new List<ActivityIB123321>()
        {
            new ActivityIB123321()
            {
                Description = "desc",
                DueDate = DateTime.Now.AddDays(10),
                Name = "Izrada prezentacije"
            },
                        new ActivityIB123321()
            {
                Description = "desc",
                DueDate = DateTime.Now.AddDays(10),
                Name = "Organizacija sastanka"
            },
                                    new ActivityIB123321()
            {
                Description = "desc",
                DueDate = DateTime.Now.AddDays(10),
                Name = "Analiza projekta"
            }
        });

        await dbContext.SaveChangesAsync();

        dbContext.RewardRules.AddRange(new List<RewardRuleIB123321>()
        {
            new RewardRuleIB123321()
            {
                ActivityId = 1,
                RewardTitle = "Izrada prezentacije - 10 points",
                MaxDaysToComplete = 5,
                NumberOfPoints = 10
            },
                        new RewardRuleIB123321()
            {
                ActivityId = 3,
                RewardTitle = "Projekt - 15 points",
                MaxDaysToComplete = 5,
                NumberOfPoints = 15
            },
        });

        dbContext.UserActivities.AddRange(new List<UserActivityIB123321>() { 
            new UserActivityIB123321() { 
                ActivityId = 1,
                UserId = 1,
                Note ="BILJEŠKA 1",
                DateAssigned = DateTime.Now,
                Status = eCommerce.Model.ActivityStatus.Assigned,
            },
                        new UserActivityIB123321() {
                ActivityId = 3,
                UserId = 2,
                Note ="BILJEŠKA 44",
                DateAssigned = DateTime.Now,
                Status = eCommerce.Model.ActivityStatus.Assigned,
            }
        });
        await dbContext.SaveChangesAsync();
    }
}

// Configure the HTTP request pipeline.
//if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

app.UseAuthorization();

app.MapControllers();

app.Run();
