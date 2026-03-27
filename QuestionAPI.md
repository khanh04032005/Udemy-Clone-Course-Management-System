# Question API Documentation

## Base URL

`/api/questions`

## 1. Question APIs

### 1.1. Tạo câu hỏi

**POST** `/api/questions`

**Request:**

```json
{
  "instructorId": 1,
  "courseId": 5,
  "content": "What is Java?",
  "options": [
    { "content": "A programming language", "correct": true },
    { "content": "A database", "correct": false }
  ]
}
```

**Response:**

```json
{
  "message": "Question added successfully",
  "questionId": 12
}
```

### 1.2. Lấy danh sách câu hỏi theo Course hoặc Instructor

**GET** ` `

**Query Params (tùy chọn):**

* `courseId` (Integer)
* `instructorId` (Integer)

**Response:**

```json
[
  {
    "questionId": 10,
    "content": "What is Java?",
    "courseId": 5,
    "instructorId": 1,
    "options": [
      { "optionId": 1, "content": "A language", "correct": true },
      { "optionId": 2, "content": "A fruit", "correct": false }
    ]
  }
]
```

### 1.3. Lấy câu hỏi theo ID

**GET** `/api/questions/{id}`

**Response 200:**

```json
{
  "questionId": 10,
  "content": "What is Java?",
  "courseId": 5,
  "instructorId": 1,
  "options": [
    { "optionId": 1, "content": "A language", "correct": true },
    { "optionId": 2, "content": "A fruit", "correct": false }
  ]
}
```

**Response 404:**

```json
{}
```

### 1.4. Cập nhật câu hỏi

**PUT** `/api/questions/{id}`

**Request:**

```json
{
  "instructorId": 1,
  "content": "Updated question content"
}
```

**Response:**

```json
{
  "message": "Question updated successfully"
}
```

### 1.5. Xóa câu hỏi

**DELETE** `/api/questions/{id}?instructorId=1`

**Response:**

```json
{
  "message": "Question deleted successfully"
}
```

## 2. Option APIs

### 2.1. Thêm option

**POST** `/api/questions/{questionId}/options`

**Request:**

```json
{
  "instructorId": 1,
  "content": "New option",
  "correct": false
}
```

**Response:**

```json
{
  "message": "Option added successfully",
  "optionId": 20
}
```

### 2.2. Cập nhật option

**PUT** `/api/questions/{questionId}/options/{optionId}`

**Request:**

```json
{
  "instructorId": 1,
  "content": "Updated option",
  "correct": true
}
```

**Response:**

```json
{
  "message": "Option updated successfully"
}
```

### 2.3. Xóa option

**DELETE** `/api/questions/{questionId}/options/{optionId}?instructorId=1`

**Response:**

```json
{
  "message": "Option deleted successfully"
}
```
