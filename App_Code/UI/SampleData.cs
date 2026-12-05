using System;
using System.Collections.Generic;

// Du lieu mau cho giao dien. Nguoi lam database thay bang du lieu that.
public class SampleEvent
{
    public int Id { get; set; }
    public string Title { get; set; }
    public string Location { get; set; }
    public DateTime StartTime { get; set; }
    public int Capacity { get; set; }
    public int Registered { get; set; }
    public string Description { get; set; }
    public int Remaining { get { return Capacity - Registered; } }
}

public static class SampleData
{
    public static List<SampleEvent> Events()
    {
        return new List<SampleEvent>
        {
            new SampleEvent { Id = 1, Title = "Workshop ASP.NET", Location = "Phòng A101", StartTime = new DateTime(2027, 1, 15, 8, 0, 0), Capacity = 50, Registered = 32, Description = "Buổi thực hành xây dựng website với ASP.NET Web Forms." },
            new SampleEvent { Id = 2, Title = "Ngày hội việc làm", Location = "Hội trường lớn", StartTime = new DateTime(2027, 2, 20, 9, 0, 0), Capacity = 200, Registered = 145, Description = "Gặp gỡ các phòng ban và tìm hiểu cơ hội phát triển nội bộ." }
        };
    }

    public static SampleEvent Find(string id)
    {
        int n;
        if (!int.TryParse(id, out n)) return null;
        return Events().Find(e => e.Id == n);
    }
}
