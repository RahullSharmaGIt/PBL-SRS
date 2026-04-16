
package com.example.demo2.utils;

import java.io.*;
import com.example.demo2.entities.Enrollment;

public class CourseRequestQueue {
    private final String FILE_PATH = "/Users/sishanhewapathirana/pendingcourse.txt";
    private final String STATUS_FILE = "/Users/sishanhewapathirana/coursestatus.txt";
    private MyQueue requestQueue = new MyQueue(100);

    public CourseRequestQueue() throws IOException {
        loadRequests();
    }

    private void loadRequests() throws IOException {
        requestQueue.clear();
        File file = new File(FILE_PATH);
        if (!file.exists()) return;
        try (BufferedReader br = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5) {
                    requestQueue.enqueue(parts);
                }
            }
        }
    }

    public String[] peek() {
        return requestQueue.peek();
    }

    public void dequeue() {
        requestQueue.dequeue();
    }

    public boolean isEmpty() {
        return requestQueue.isEmpty();
    }

    public void updateStatus(Enrollment enrollment) throws IOException {
        File inputFile = new File(FILE_PATH);
        File statusFile = new File(STATUS_FILE);
        boolean updated = false;

        if (!inputFile.exists()) return;

        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new FileReader(inputFile))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5) {
                    if (parts[0].equals(enrollment.getCourseId()) && parts[1].equals(enrollment.getUsername())) {
                        updated = true; // remove matched line
                    } else {
                        sb.append(line).append("\n");
                    }
                }
            }
        }

        try (BufferedWriter bw = new BufferedWriter(new FileWriter(inputFile))) {
            bw.write(sb.toString());
        }

        if (updated) {
            try (BufferedWriter bw = new BufferedWriter(new FileWriter(statusFile, true))) {
                bw.write(enrollment.getCourseId() + "," + enrollment.getUsername() + "," + enrollment.getStatus() + "\n");
            }
        }
    }

    private static class MyQueue {
        private String[][] data;
        private int front, rear, size, capacity;

        public MyQueue(int capacity) {
            this.capacity = capacity;
            data = new String[capacity][];
            front = 0;
            rear = -1;
            size = 0;
        }

        public void enqueue(String[] item) {
            if (size == capacity) return;
            rear = (rear + 1) % capacity;
            data[rear] = item;
            size++;
        }

        public String[] dequeue() {
            if (isEmpty()) return null;
            String[] item = data[front];
            front = (front + 1) % capacity;
            size--;
            return item;
        }

        public String[] peek() {
            if (isEmpty()) return null;
            return data[front];
        }

        public boolean isEmpty() {
            return size == 0;
        }

        public void clear() {
            front = 0;
            rear = -1;
            size = 0;
        }
    }
}
