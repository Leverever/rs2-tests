using eCommerce.Services;
using eCommerce.Services.Database;
using eCommerce.Services.ProductStateMachine;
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
builder.Services.AddTransient<IToDoService, ToDoService>();

builder.Services.AddTransient<BaseProductState>();
builder.Services.AddTransient<InitialProductState>();
builder.Services.AddTransient<DraftProductState>();
builder.Services.AddTransient<ActiveProductState>();
builder.Services.AddTransient<DeactivatedProductState>();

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

    if (!dbContext.ToDos.Any())
    {
        List<ToDo4924> todos = new List<ToDo4924>()
        {
            new ToDo4924 {
                Title = "Todo 1",
                Description ="Opis od 1",
                RealizationDate = DateTime.Now,
                Status = eCommerce.Model.ToDoStatus.U_Toku,
                UserId = dbContext.Users.First().Id
            },

            new ToDo4924 {
                Title = "Todo 2",
                Description ="Opis od 2",
                RealizationDate = DateTime.Now,
                Status = eCommerce.Model.ToDoStatus.U_Toku,
                UserId = dbContext.Users.OrderBy(u => u.Id).Last().Id
            },

            new ToDo4924 {
                Title = "Todo 3",
                Description ="Opis od 3",
                RealizationDate = DateTime.Now,
                Status = eCommerce.Model.ToDoStatus.U_Toku,
                UserId = dbContext.Users.First().Id
            },

            new ToDo4924 {
                Title = "Todo 4",
                Description ="Opis od 4",
                RealizationDate = DateTime.Now,
                Status = eCommerce.Model.ToDoStatus.U_Toku,
                UserId = dbContext.Users.OrderBy(u => u.Id).Last().Id
            }
        };

        dbContext.ToDos.AddRange(todos);
        dbContext.SaveChanges();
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
