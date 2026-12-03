export type Student = {
  id: string;
  name: string;
  grade: string;
  section?: string;
};

export const grades = ['PK', 'K', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12'] as const;

export const classesByGrade: Partial<Record<(typeof grades)[number], readonly string[]>> = {
  '3': ['3A', '3B'],
  '5': ['5A', '5B'],
  '6': ['6A', '6B'],
  '7': ['7A', '7B'],
  '8': ['8A', '8B'],
};

export type RosterStudent = Student & { classCode: string };

export const classCodes = grades.flatMap(grade => classesByGrade[grade] ?? [grade]);
