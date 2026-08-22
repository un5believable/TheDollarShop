using System.Net.Http;

var builder = WebApplication.CreateBuilder(args);

// Add services(Razor Pages) to the container.
builder.Services.AddRazorPages();

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error");
    app.UseHsts();
}

//app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

app.UseAuthorization();

app.MapRazorPages();



await app.RunAsync("http://0.0.0.0:8080");

