
# API Test & TakeTest

## 1. Tạo mới Test
**Endpoint:** `POST /api/tests`  
**Mục đích:** Thêm một bài kiểm tra mới cho khóa học.

### Request Body
```json
{
  "courseId": 1,
  "title": "Test 1",
  "description": "Mô tả bài test",
  "timeLimit": 60,
  "passScore": 70,
  "weight": 0.5
}
```

### Response Success
```json
{
  "message": "Test added successfully",
  "testId": 123
}
```

### Response Error
```json
{
  "message": "Invalid input"
}
```

---

## 2. Lấy danh sách Test theo Course
**Endpoint:** `GET /api/tests?courseId={courseId}`

### Query Parameters
- `courseId` (bắt buộc) – ID khóa học.

### Response Success
```json
[
  {
    "testId": 123,
    "title": "Test 1",
    "description": "Mô tả bài test",
    "timeLimit": 60,
    "passScore": 70,
    "weight": 0.5,
    "questionIds": [1, 2, 3]
  },
  {
    "testId": 124,
    "title": "Test 2",
    "description": "Mô tả test khác",
    "timeLimit": 45,
    "passScore": 60,
    "weight": 0.3,
    "questionIds": [4, 5]
  }
]
```

### Response Error
```json
{
  "message": "Missing parameters"
}
```

---

## 3. Lấy danh sách câu hỏi của một Test
**Endpoint:** `GET /api/tests/{testId}/questions`

### Path Parameters
- `testId` – ID bài test.

### Response Success
```json
{
  "testId": 123,
  "questionIds": [1, 2, 3]
}
```

### Response Error
```json
{
  "message": "Test not found"
}
```

---

## 4. Thêm câu hỏi vào Test
**Endpoint:** `POST /api/tests/{testId}/questions`

### Path Parameters
- `testId` – ID bài test.

### Request Body
```json
{
  "courseId": 1,
  "questionId": 5,
  "instructorId": 10
}
```

### Response Success
```json
{
  "message": "Question added to test successfully"
}
```

### Response Error
```json
{
  "message": "Question already exists in test"
}
```

---

## 5. Xóa câu hỏi khỏi Test
**Endpoint:** `DELETE /api/tests/{testId}/questions/{questionId}?courseId={courseId}`

### Path Parameters
- `testId` – ID bài test.
- `questionId` – ID câu hỏi.

### Query Parameters
- `courseId` – ID khóa học.

### Response Success
```json
{
  "message": "Question removed from test successfully"
}
```

### Response Error
```json
{
  "message": "Question does not exist in test"
}
```

---

## 6. Lấy Test theo TestId
**Endpoint:** `GET /api/tests/{testId}`

### Path Parameters
- `testId` – ID bài test.

### Response Success
```json
{
  "testId": 123,
  "courseId": 1,
  "title": "Test 1",
  "description": "Mô tả bài test",
  "timeLimit": 60,
  "passScore": 70,
  "weight": 0.5,
  "questionIds": [1, 2, 3]
}
```

### Response Error
```json
{
  "message": "Test not found"
}
```


---

**Ghi chú:**
- `questionIds` chỉ chứa ID câu hỏi, FE sẽ gọi `GET /api/questions/{id}` để lấy chi tiết.
- Tất cả lỗi đều trả về JSON với key `"message"` để FE hiển thị.

---

## 7. Thêm điểm cho học sinh (TakeTest)
**Endpoint:** `POST /api/tests/{testId}/take`  
**Mục đích:** Ghi điểm của học sinh sau khi làm bài test.

### Path Parameters
- `testId` – ID bài test.

### Request Body
```json
{
  "studentId": 101,
  "courseId": 1,
  "grade": 85.0
}
```

### Response Success
```json
{
  "message": "Grade recorded successfully"
}
```

### Response Error
```json
{
  "message": "Database error:..."
}
```

---

## 8. Lấy điểm của học sinh theo Test
**Endpoint:** `GET /api/tests/{testId}/take/{studentId}?courseId={courseId}`

### Path Parameters
- `testId` – ID bài test.
- `studentId` – ID học sinh.

### Query Parameters
- `courseId` – ID khóa học.

### Response Success
```json
{
  "studentId": 101,
  "testId": 123,
  "courseId": 1,
  "grade": 85.0
}
```

### Response Error
```json
{
  "message": "Grade not found"
}
```

## 9. Lấy điểm của tất cả học sinh theo Test
**Endpoint:** `GET /api/tests/{testId}/takes`

### Path Parameters
- `testId` – ID bài test.
- `studentId` – ID học sinh.

### Response Success
```json
[
  {
    "studentId": 2,
    "testId": 2,
    "courseId": 1,
    "grade": 5.0
  },
  {
    "studentId": 2,
    "testId": 2,
    "courseId": 1,
    "grade": 5.0
  }
]
```

## 10. Lấy điểm các bài test của học sinh
**Endpoint:** `GET /api/tests/student/{studentId}?courseId={courseId}`

### Path Parameters
- `studentId` – ID học sinh.

### Query Parameters
- `courseId` – ID khóa học (nếu như muốn lấy theo khóa học).

### Response Success
```json
[
  {
    "studentId": 2,
    "testId": 1,
    "courseId": 1,
    "grade": 5.0
  },
  {
    "studentId": 2,
    "testId": 2,
    "courseId": 1,
    "grade": 5.0
  }
]
```
