export interface Subject {
  id: number;
  code: string;
  name: string;
  units: number;
  grade?: string;
  status: 'enrolled' | 'completed' | 'failed' | 'dropped';
}

export interface Semester {
  id: number;
  name: string;
  schoolYear: string;
  term: '1st' | '2nd' | 'Summer';
  subjects: Subject[];
  totalUnits: number;
  tuitionFee: number;
  miscellaneousFee: number;
  otherFees: number;
  totalFee: number;
  amountPaid: number;
  balance: number;
  status: 'paid' | 'partial' | 'unpaid' | 'overdue';
}
