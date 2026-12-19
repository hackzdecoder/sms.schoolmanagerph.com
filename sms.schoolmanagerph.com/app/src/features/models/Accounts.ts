export interface AccountSummary {
  totalBalance: number;
  totalPaid: number;
  totalPending: number;
  totalOverdue: number;
  totalDue: number;
  totalUnits: number;
  totalSubjects: number;
}

export interface AccountDetails {
  name: string;
  studentId: string;
  course: string;
  yearLevel: string;
  email: string;
  contact: string;
  address: string;
  status: string;
  currentSchoolYear: string;
  currentSemester: string;
  program: string;
  college: string;
}
