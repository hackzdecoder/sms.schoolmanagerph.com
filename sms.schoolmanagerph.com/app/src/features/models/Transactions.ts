export interface Transaction {
  id: number;
  date: string;
  description: string;
  amount: number;
  status: string;
  reference: string;
  payment_method?: string;
  payment_date?: string;
  notes?: string;
  category?: string;
  due_date?: string;
  semester_id?: number;
  schoolYear?: string;
}
