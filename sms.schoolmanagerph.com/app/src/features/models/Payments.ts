export interface PaymentHistory {
  id: number;
  date: string;
  amount: number;
  method: string;
  reference: string;
  status: string;
  semester_id?: number;
}
