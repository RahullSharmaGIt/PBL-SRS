
package com.example.demo2.utils;

import com.example.demo2.entities.RegistrationRecord;

public class RegistrationSorter {

    public static void sortByTime(RegistrationRecord[] records, boolean ascending) {
        for (int i = 0; i < records.length - 1; i++) {
            for (int j = i + 1; j < records.length; j++) {
                boolean condition = ascending
                        ? records[i].getRegistrationTime().compareTo(records[j].getRegistrationTime()) > 0
                        : records[i].getRegistrationTime().compareTo(records[j].getRegistrationTime()) < 0;

                if (condition) {
                    RegistrationRecord temp = records[i];
                    records[i] = records[j];
                    records[j] = temp;
                }
            }
        }
    }

    public void sortByUsername(RegistrationRecord[] records, boolean ascending) {
        for (int i = 0; i < records.length - 1; i++) {
            for (int j = i + 1; j < records.length; j++) {
                boolean condition = ascending
                        ? records[i].getUsername().compareToIgnoreCase(records[j].getUsername()) > 0
                        : records[i].getUsername().compareToIgnoreCase(records[j].getUsername()) < 0;

                if (condition) {
                    RegistrationRecord temp = records[i];
                    records[i] = records[j];
                    records[j] = temp;
                }
            }
        }
    }
}
