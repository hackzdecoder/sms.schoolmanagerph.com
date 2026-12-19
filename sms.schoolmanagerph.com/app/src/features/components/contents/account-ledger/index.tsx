import { useCallback, useEffect, useMemo, useState } from 'react';
import { useSelector } from 'react-redux';
import {
  Alert,
  Box,
  Button,
  Card,
  CardContent,
  Chip,
  Dialog,
  DialogActions,
  DialogContent,
  DialogTitle,
  Divider,
  FormControl,
  Grid,
  IconButton,
  InputAdornment,
  MenuItem,
  Paper,
  Skeleton,
  Stack,
  Tab,
  Table,
  TableBody,
  TableCell,
  TableContainer,
  TableHead,
  TablePagination,
  TableRow,
  Tabs,
  TextField,
  Tooltip,
  Typography,
} from '@mui/material';
import Select, { type SelectChangeEvent } from '@mui/material/Select';
import { alpha } from '@mui/material/styles';
import { Iconify } from 'src/components/iconify';
import ModalDialogContent from 'src/features/components/dialogs/ModalDialog';
import {
  getAccountDetails,
  getPaymentHistory,
  getSemesters,
  getTransactions,
} from 'src/features/utilities/hooks/useAccountLedgerApi';
import { useAppDispatch } from 'src/features/utilities/store/useStore';
import PreviousBalancePage from './PreviousBalancePage';
import {
  clearAccountResponse,
  clearPaymentHistoryResponse,
  clearSemestersResponse,
  clearTransactionsResponse,
} from './slice';

// ============================================================
//  COMPONENT
// ============================================================

export default function AccountContent() {
  const dispatch = useAppDispatch();

  // ============================================================
  //  REDUX STATE
  // ============================================================

  const accountDetailsState = useSelector((state: any) => state.accountLedger.accountDetails);
  const semestersState = useSelector((state: any) => state.accountLedger.semesters);
  const transactionsState = useSelector((state: any) => state.accountLedger.transactions);
  const paymentHistoryState = useSelector((state: any) => state.accountLedger.paymentHistory);

  const accountDetails = useMemo(
    () => accountDetailsState?.values?.data || null,
    [accountDetailsState?.values?.data],
  );
  const semestersData = useMemo(
    () => semestersState?.values?.data || [],
    [semestersState?.values?.data],
  );
  const transactionsData = useMemo(
    () => transactionsState?.values?.data || [],
    [transactionsState?.values?.data],
  );
  const paymentHistoryData = useMemo(
    () => paymentHistoryState?.values?.data || [],
    [paymentHistoryState?.values?.data],
  );

  const isLoading =
    accountDetailsState?.isLoading ||
    semestersState?.isLoading ||
    transactionsState?.isLoading ||
    paymentHistoryState?.isLoading;

  // ============================================================
  //  LOCAL STATE
  // ============================================================

  const [page, setPage] = useState<number>(0);
  const [rowsPerPage, setRowsPerPage] = useState<number>(5);
  const [searchTerm, setSearchTerm] = useState<string>('');
  const [filterStatus, setFilterStatus] = useState<string>('all');
  const [filterSchoolYear, setFilterSchoolYear] = useState<string>('all');
  const [accountModalOpen, setAccountModalOpen] = useState<boolean>(false);
  const [transactionModalOpen, setTransactionModalOpen] = useState<boolean>(false);
  const [semesterModalOpen, setSemesterModalOpen] = useState<boolean>(false);
  const [selectedTransaction, setSelectedTransaction] = useState<any>(null);
  const [selectedSemester, setSelectedSemester] = useState<any>(null);
  const [tabValue, setTabValue] = useState<number>(0);
  const [fetchError, setFetchError] = useState<string | null>(null);
  const [selectedApplet, setSelectedApplet] = useState<any>(null);
  const [appletDialogOpen, setAppletDialogOpen] = useState<boolean>(false);
  const [showPreviousBalancePage, setShowPreviousBalancePage] = useState<boolean>(false);
  const [isRefreshing, setIsRefreshing] = useState<boolean>(false);

  // ============================================================
  //  REFRESH DATA FUNCTION
  // ============================================================

  const refreshData = useCallback(async () => {
    setIsRefreshing(true);
    try {
      setFetchError(null);
      // Clear Redux state first
      dispatch(clearAccountResponse());
      dispatch(clearSemestersResponse());
      dispatch(clearTransactionsResponse());
      dispatch(clearPaymentHistoryResponse());

      // Fetch fresh data
      await dispatch(getAccountDetails()).unwrap();
      await dispatch(getSemesters()).unwrap();
      await dispatch(getTransactions()).unwrap();
      await dispatch(getPaymentHistory()).unwrap();
    } catch (err: any) {
      console.error('Error refreshing account data:', err);
      setFetchError(err?.message || 'Failed to refresh account data. Please try again.');
    } finally {
      setIsRefreshing(false);
    }
  }, [dispatch]);

  // ============================================================
  //  EFFECTS
  // ============================================================

  useEffect(() => {
    const fetchData = async () => {
      try {
        setFetchError(null);
        await dispatch(getAccountDetails()).unwrap();
        await dispatch(getSemesters()).unwrap();
        await dispatch(getTransactions()).unwrap();
        await dispatch(getPaymentHistory()).unwrap();
      } catch (err: any) {
        console.error('Error fetching account data:', err);
        setFetchError(err?.message || 'Failed to load account data. Please try again.');
      }
    };

    fetchData();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // ============================================================
  //  GET CURRENT SCHOOL YEAR
  // ============================================================

  const currentSchoolYear = useMemo(() => {
    const now = new Date();
    const year = now.getFullYear();
    const month = now.getMonth() + 1;

    if (month >= 6) {
      return `${year}-${year + 1}`;
    }
    return `${year - 1}-${year}`;
  }, []);

  // ============================================================
  //  UTILITY FUNCTIONS
  // ============================================================

  function formatCurrency(amount: number): string {
    if (amount === undefined || amount === null || isNaN(amount)) {
      return '₱0.00';
    }
    return new Intl.NumberFormat('en-PH', {
      style: 'currency',
      currency: 'PHP',
      minimumFractionDigits: 2,
    }).format(amount);
  }

  function getStatusColor(status: string): 'success' | 'warning' | 'error' | 'default' {
    switch (status?.toLowerCase()) {
      case 'paid':
      case 'completed':
        return 'success';
      case 'partial':
        return 'warning';
      case 'active':
        return 'warning';
      case 'pending':
        return 'warning';
      case 'unpaid':
        return 'error';
      case 'overdue':
        return 'error';
      default:
        return 'default';
    }
  }

  function getStatusLabel(status: string): string {
    if (!status) return 'N/A';
    return status.charAt(0).toUpperCase() + status.slice(1);
  }

  function getNumber(value: any): number {
    const num = Number(value);
    return isNaN(num) ? 0 : num;
  }

  // ============================================================
  //  APPLET DATA WITH BREAKDOWNS
  // ============================================================

  // 1. Previous Account Balance
  const previousAccountBalance = useMemo(() => {
    let total = 0;
    const records: any[] = [];

    semestersData.forEach((sem: any) => {
      const balance = getNumber(sem.balance);
      if (sem.school_year !== currentSchoolYear && balance > 0) {
        total += balance;
        records.push({
          school_year: sem.school_year || 'N/A',
          enrollment_number: sem.enrollment_number || 'N/A',
          level: sem.level || sem.year_level || 'N/A',
          section_course: sem.section || sem.section_course || 'N/A',
          original_amount: getNumber(sem.total_fee) || getNumber(sem.tuition_fee) || 0,
          paid_amount: getNumber(sem.amount_paid) || 0,
          account_balance: balance,
          status: sem.status || 'N/A',
        });
      }
    });

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `Balance from ${records.length} previous school year(s)`;
    } else {
      breakdown = 'No previous balance found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Previous Balance',
      description: 'Unpaid Account Balance for the Previous School Years.',
      breakdown,
      appletType: 'previous_balance',
      columns: [
        { key: 'school_year', label: 'School Year' },
        { key: 'enrollment_number', label: 'Enrollment Number' },
        { key: 'level', label: 'Level' },
        { key: 'section_course', label: 'Section' },
        { key: 'original_amount', label: 'Total Amount', isCurrency: true },
        { key: 'paid_amount', label: 'Amount Paid', isCurrency: true },
        { key: 'account_balance', label: 'Remaining Balance', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [semestersData, currentSchoolYear]);

  // 2. Current Enrollment Fee Balance
  const currentEnrollmentFeeBalance = useMemo(() => {
    let total = 0;
    const records: any[] = [];

    semestersData.forEach((sem: any) => {
      const balance = getNumber(sem.balance);
      if (sem.school_year === currentSchoolYear && balance > 0) {
        total += balance;
        records.push({
          school_year: sem.school_year || 'N/A',
          enrollment_number: sem.enrollment_number || 'N/A',
          level: sem.level || sem.year_level || 'N/A',
          section_course: sem.section || sem.section_course || 'N/A',
          original_amount: getNumber(sem.total_fee) || getNumber(sem.tuition_fee) || 0,
          paid_amount: getNumber(sem.amount_paid) || 0,
          account_balance: balance,
          status: sem.status || 'N/A',
        });
      }
    });

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} enrollment record(s) for ${currentSchoolYear}`;
    } else {
      breakdown = 'No current enrollment balance';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Enrollment Balance',
      description: "Unpaid balance in the Current School Year's Enrollment Fees.",
      breakdown,
      appletType: 'enrollment_balance',
      columns: [
        { key: 'school_year', label: 'School Year' },
        { key: 'enrollment_number', label: 'Enrollment Number' },
        { key: 'level', label: 'Level' },
        { key: 'section_course', label: 'Section' },
        { key: 'original_amount', label: 'Total Amount', isCurrency: true },
        { key: 'paid_amount', label: 'Amount Paid', isCurrency: true },
        { key: 'account_balance', label: 'Remaining Balance', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [semestersData, currentSchoolYear]);

  // 3. Total Current Installment Balance
  const totalCurrentInstallmentBalance = useMemo(() => {
    let total = 0;
    const records: any[] = [];
    const monthNames = [
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
      'January',
      'February',
      'March',
    ];

    transactionsData.forEach((trans: any) => {
      const amount = getNumber(trans.amount);
      if (trans.category === 'Installment' && amount < 0) {
        total += Math.abs(amount);

        let monthName = 'N/A';
        if (trans.due_date) {
          const dueDate = new Date(trans.due_date);
          const monthIndex = dueDate.getMonth();
          if (monthIndex >= 5) {
            monthName = monthNames[monthIndex - 5] || 'N/A';
          } else {
            monthName = monthNames[monthIndex + 7] || 'N/A';
          }
        }

        records.push({
          month: monthName,
          due_date: trans.due_date ? new Date(trans.due_date).toLocaleDateString() : 'N/A',
          amount_due: Math.abs(amount),
          status: trans.status || 'N/A',
        });
      }
    });

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} installment month(s) with balance`;
    } else {
      breakdown = 'No installment balance found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Installment Balance',
      description:
        'Summation of all the Unpaid Monthly Balances in the Current School Year (10 Months).',
      breakdown,
      appletType: 'installment_balance',
      columns: [
        { key: 'month', label: 'Month' },
        { key: 'due_date', label: 'Due Date' },
        { key: 'amount_due', label: 'Amount Due', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [transactionsData]);

  // 4. Other Fees Account Balance
  const otherFeesAccountBalance = useMemo(() => {
    let total = 0;
    const records: any[] = [];

    transactionsData.forEach((trans: any) => {
      const amount = getNumber(trans.amount);
      if (trans.category === 'Other' && amount < 0) {
        total += Math.abs(amount);
        records.push({
          fee_name: trans.description || trans.fee_name || 'Other Fee',
          amount: Math.abs(amount),
          status: trans.status || 'N/A',
        });
      }
    });

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} other fee(s) with balance`;
    } else {
      breakdown = 'No other fees balance found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Other Fees',
      description: 'Summation of all the Unpaid Balances on Other Fees in the system.',
      breakdown,
      appletType: 'other_fees',
      columns: [
        { key: 'fee_name', label: 'Fee Description' },
        { key: 'amount', label: 'Amount', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [transactionsData]);

  // 5. Total Account Balance
  const totalAccountBalance = useMemo(() => {
    const total =
      getNumber(previousAccountBalance.total) +
      getNumber(currentEnrollmentFeeBalance.total) +
      getNumber(totalCurrentInstallmentBalance.total) +
      getNumber(otherFeesAccountBalance.total);

    const breakdown =
      `Previous: ${formatCurrency(previousAccountBalance.total)} + ` +
      `Enrollment: ${formatCurrency(currentEnrollmentFeeBalance.total)} + ` +
      `Installment: ${formatCurrency(totalCurrentInstallmentBalance.total)} + ` +
      `Other Fees: ${formatCurrency(otherFeesAccountBalance.total)}`;

    const records = [
      {
        previous_balance: previousAccountBalance.total,
        enrollment_balance: currentEnrollmentFeeBalance.total,
        installment_balance: totalCurrentInstallmentBalance.total,
        other_fees_balance: otherFeesAccountBalance.total,
        total_amount: total,
      },
    ];

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Total Amount Due',
      description:
        "Sum of the Student's Previous Account Balance, Current Enrollment Balance, Total Current Installment Balance, and Total Other Fees Account Balances.",
      breakdown,
      appletType: 'total_balance',
      columns: [
        { key: 'previous_balance', label: 'Previous Balance', isCurrency: true },
        { key: 'enrollment_balance', label: 'Enrollment Balance', isCurrency: true },
        { key: 'installment_balance', label: 'Installment Balance', isCurrency: true },
        { key: 'other_fees_balance', label: 'Other Fees Balance', isCurrency: true },
        { key: 'total_amount', label: 'TOTAL AMOUNT DUE', isCurrency: true },
      ],
    };
  }, [
    previousAccountBalance,
    currentEnrollmentFeeBalance,
    totalCurrentInstallmentBalance,
    otherFeesAccountBalance,
  ]);

  // 6. Prepaid Account Available Balance
  const prepaidAccountBalance = useMemo(() => {
    let total = 0;
    const records: any[] = [];

    paymentHistoryData.forEach((payment: any) => {
      const amount = getNumber(payment.amount);
      if (payment.method === 'Prepaid') {
        total += amount;
        records.push({
          date: payment.date || 'N/A',
          reference: payment.reference || 'N/A',
          amount,
          status: payment.status || 'completed',
        });
      }
    });

    if (records.length === 0) {
      const prepaidTotal = getNumber(
        paymentHistoryData.reduce((sum: number, p: any) => {
          if (p.method === 'Prepaid') {
            return sum + getNumber(p.amount);
          }
          return sum;
        }, 0),
      );

      if (prepaidTotal > 0) {
        total = prepaidTotal;
        records.push({
          date: 'N/A',
          reference: 'N/A',
          amount: prepaidTotal,
          status: 'active',
        });
      }
    }

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} prepaid transaction(s)`;
    } else {
      breakdown = 'No prepaid balance found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Prepaid Balance',
      description: "Current Available Balance on the Student's Prepaid Account.",
      breakdown,
      appletType: 'prepaid_balance',
      columns: [
        { key: 'date', label: 'Date' },
        { key: 'reference', label: 'Reference' },
        { key: 'amount', label: 'Amount', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [paymentHistoryData]);

  // 7. Prepaid Account Transaction History
  const prepaidTransactionHistory = useMemo(() => {
    const records: any[] = [];
    let total = 0;

    paymentHistoryData.forEach((payment: any) => {
      const amount = getNumber(payment.amount);
      if (payment.method === 'Prepaid') {
        total += amount;
        records.push({
          date: payment.date || 'N/A',
          reference: payment.reference || 'N/A',
          amount,
          status: payment.status || 'completed',
        });
      }
    });

    records.sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime());

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} prepaid transaction(s) recorded`;
    } else {
      breakdown = 'No prepaid transactions found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Prepaid History',
      description: 'Prepaid Account Transaction History',
      breakdown,
      appletType: 'prepaid_history',
      columns: [
        { key: 'date', label: 'Date' },
        { key: 'reference', label: 'Reference' },
        { key: 'amount', label: 'Amount', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [paymentHistoryData]);

  // 8. Current Installment Account Dues
  const currentInstallmentDues = useMemo(() => {
    const dues: any[] = [];
    const currentDate = new Date();
    currentDate.setHours(0, 0, 0, 0);
    let totalDue = 0;
    const monthNames = [
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
      'January',
      'February',
      'March',
    ];

    transactionsData.forEach((trans: any) => {
      const amount = getNumber(trans.amount);
      if (
        trans.category === 'Installment' &&
        amount < 0 &&
        trans.status !== 'paid' &&
        trans.status !== 'overdue'
      ) {
        const dueDate = trans.due_date ? new Date(trans.due_date) : null;
        if (dueDate && dueDate >= currentDate) {
          let monthName = 'N/A';
          const monthIndex = dueDate.getMonth();
          if (monthIndex >= 5) {
            monthName = monthNames[monthIndex - 5] || 'N/A';
          } else {
            monthName = monthNames[monthIndex + 7] || 'N/A';
          }

          dues.push({
            month: monthName,
            due_date: dueDate.toLocaleDateString(),
            amount_due: Math.abs(amount),
            status: trans.status || 'pending',
          });
          totalDue += Math.abs(amount);
        }
      }
    });

    dues.sort((a, b) => new Date(a.due_date).getTime() - new Date(b.due_date).getTime());

    let breakdown = '';
    if (dues.length > 0) {
      breakdown = `${dues.length} upcoming installment(s) due`;
    } else {
      breakdown = 'No upcoming dues found';
    }

    return {
      total: totalDue,
      formatted: formatCurrency(totalDue),
      records: dues,
      count: dues.length,
      label: 'Current Dues',
      description: 'Current amount dues and its due date for the current school year.',
      breakdown,
      appletType: 'current_dues',
      columns: [
        { key: 'month', label: 'Month' },
        { key: 'due_date', label: 'Due Date' },
        { key: 'amount_due', label: 'Amount Due', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [transactionsData]);

  // 9. Current Overdue Installment Accounts
  const currentOverdueInstallments = useMemo(() => {
    const overdue: any[] = [];
    let totalOverdue = 0;
    const monthNames = [
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
      'January',
      'February',
      'March',
    ];

    transactionsData.forEach((trans: any) => {
      const amount = getNumber(trans.amount);
      if (trans.category === 'Installment' && amount < 0 && trans.status === 'overdue') {
        let monthName = 'N/A';
        if (trans.due_date) {
          const dueDate = new Date(trans.due_date);
          const monthIndex = dueDate.getMonth();
          if (monthIndex >= 5) {
            monthName = monthNames[monthIndex - 5] || 'N/A';
          } else {
            monthName = monthNames[monthIndex + 7] || 'N/A';
          }
        }

        overdue.push({
          month: monthName,
          due_date: trans.due_date ? new Date(trans.due_date).toLocaleDateString() : 'N/A',
          amount_overdue: Math.abs(amount),
          status: 'OVERDUE',
        });
        totalOverdue += Math.abs(amount);
      }
    });

    overdue.sort((a, b) => new Date(a.due_date).getTime() - new Date(b.due_date).getTime());

    let breakdown = '';
    if (overdue.length > 0) {
      breakdown = `${overdue.length} overdue installment(s)`;
    } else {
      breakdown = 'No overdue installments found';
    }

    return {
      total: totalOverdue,
      formatted: formatCurrency(totalOverdue),
      records: overdue,
      count: overdue.length,
      label: 'Overdue',
      description:
        'Overdue monthly installments based on overdue status in the monthly_account_balance table.',
      breakdown,
      appletType: 'overdue_installments',
      columns: [
        { key: 'month', label: 'Month' },
        { key: 'due_date', label: 'Due Date' },
        { key: 'amount_overdue', label: 'Amount Overdue', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [transactionsData]);

  // 10. Payment Transactions / History
  const paymentTransactions = useMemo(() => {
    const records: any[] = [];
    let total = 0;

    paymentHistoryData.forEach((payment: any) => {
      const amount = getNumber(payment.amount);
      if (amount > 0 && payment.method !== 'Prepaid') {
        total += amount;
        records.push({
          date: payment.date || 'N/A',
          reference: payment.reference || 'N/A',
          payment_method: payment.method || 'N/A',
          amount,
          status: payment.status || 'completed',
        });
      }
    });

    records.sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime());

    let breakdown = '';
    if (records.length > 0) {
      breakdown = `${records.length} payment transaction(s) recorded`;
    } else {
      breakdown = 'No payment history found';
    }

    return {
      total,
      formatted: formatCurrency(total),
      records,
      count: records.length,
      label: 'Payment History',
      description: 'Payment Transactions / History',
      breakdown,
      appletType: 'payment_history',
      columns: [
        { key: 'date', label: 'Date' },
        { key: 'reference', label: 'Reference' },
        { key: 'payment_method', label: 'Payment Method' },
        { key: 'amount', label: 'Amount', isCurrency: true },
        { key: 'status', label: 'Status', isStatus: true },
      ],
    };
  }, [paymentHistoryData]);

  // ============================================================
  //  COMPUTED VALUES
  // ============================================================

  const schoolYears = useMemo(() => {
    const years = semestersData.map((s: any) => s.school_year);
    return ['all', ...new Set(years)];
  }, [semestersData]);

  const filteredSemesters = useMemo(() => {
    if (filterSchoolYear === 'all') return semestersData;
    return semestersData.filter((s: any) => s.school_year === filterSchoolYear);
  }, [semestersData, filterSchoolYear]);

  const currentSemester = useMemo(
    () =>
      semestersData.find(
        (s: any) => s.status === 'partial' || s.status === 'unpaid' || s.status === 'overdue',
      ),
    [semestersData],
  );

  const filteredTransactions = useMemo(() => {
    if (!transactionsData || transactionsData.length === 0) {
      return [];
    }

    return transactionsData.filter((transaction: any) => {
      const searchLower = searchTerm.toLowerCase();
      const description = transaction.description || '';
      const reference = transaction.reference || '';

      const matchesSearch =
        searchTerm === '' ||
        description.toLowerCase().includes(searchLower) ||
        reference.toLowerCase().includes(searchLower);

      const matchesStatus = filterStatus === 'all' || transaction.status === filterStatus;
      const matchesSchoolYear =
        filterSchoolYear === 'all' || transaction.school_year === filterSchoolYear;

      return matchesSearch && matchesStatus && matchesSchoolYear;
    });
  }, [transactionsData, searchTerm, filterStatus, filterSchoolYear]);

  const paginatedTransactions = useMemo(() => filteredTransactions.slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage), [filteredTransactions, page, rowsPerPage]);

  // ============================================================
  //  LAST PAYMENT AND CURRENT CHARGES (BEFORE EARLY RETURNS)
  // ============================================================

  const lastPayment = useMemo(() => {
    if (paymentHistoryData.length === 0) return null;
    return paymentHistoryData[0];
  }, [paymentHistoryData]);

  const currentCharges = useMemo(() => (
      getNumber(currentEnrollmentFeeBalance.total) +
      getNumber(totalCurrentInstallmentBalance.total) +
      getNumber(otherFeesAccountBalance.total)
    ), [currentEnrollmentFeeBalance, totalCurrentInstallmentBalance, otherFeesAccountBalance]);

  // ============================================================
  //  HANDLERS
  // ============================================================

  const handleChangePage = useCallback((event: unknown, newPage: number) => {
    setPage(newPage);
  }, []);

  const handleChangeRowsPerPage = useCallback((event: React.ChangeEvent<HTMLInputElement>) => {
    setRowsPerPage(parseInt(event.target.value, 10));
    setPage(0);
  }, []);

  const handleFilterStatusChange = useCallback((event: SelectChangeEvent) => {
    setFilterStatus(event.target.value);
    setPage(0);
  }, []);

  const handleFilterSchoolYearChange = useCallback((event: SelectChangeEvent) => {
    setFilterSchoolYear(event.target.value);
    setPage(0);
  }, []);

  const handleSearchChange = useCallback((event: React.ChangeEvent<HTMLInputElement>) => {
    setSearchTerm(event.target.value);
    setPage(0);
  }, []);

  const handleAccountModalOpen = useCallback(() => setAccountModalOpen(true), []);
  const handleAccountModalClose = useCallback(() => setAccountModalOpen(false), []);

  const handleTransactionModalOpen = useCallback((transaction: any) => {
    setSelectedTransaction(transaction);
    setTransactionModalOpen(true);
  }, []);

  const handleTransactionModalClose = useCallback(() => {
    setTransactionModalOpen(false);
    setSelectedTransaction(null);
  }, []);

  const handleSemesterModalOpen = useCallback((semester: any) => {
    setSelectedSemester(semester);
    setSemesterModalOpen(true);
  }, []);

  const handleSemesterModalClose = useCallback(() => {
    setSemesterModalOpen(false);
    setSelectedSemester(null);
  }, []);

  const handleTabChange = useCallback((_: React.SyntheticEvent, newValue: number) => {
    setTabValue(newValue);
  }, []);

  const handleBackToSummary = useCallback(() => {
    setShowPreviousBalancePage(false);
    // Refresh data when coming back to summary
    refreshData();
  }, [refreshData]);

  // ============================================================
  //  APPLET HANDLERS
  // ============================================================

  const handleAppletClick = (applet: any) => {
    // Check if this is the Previous Balance applet
    if (applet?.appletType === 'previous_balance' || applet?.label === 'Previous Balance') {
      setShowPreviousBalancePage(true);
      return;
    }

    // For all other applets, show the dialog
    if (applet && applet.records !== undefined) {
      setSelectedApplet(applet);
      setAppletDialogOpen(true);
    } else {
      setSelectedApplet({
        label: applet?.label || 'Details',
        description: applet?.description || '',
        formatted: applet?.formatted || '₱0.00',
        breakdown: applet?.breakdown || 'No data available',
        records: applet?.records || [],
        total: applet?.total || 0,
        columns: applet?.columns || [],
        appletType: applet?.appletType || 'default',
      });
      setAppletDialogOpen(true);
    }
  };

  const handleAppletDialogClose = () => {
    setAppletDialogOpen(false);
    setSelectedApplet(null);
  };

  // ============================================================
  //  SEMESTER STATUS CHIP
  // ============================================================

  const getSemesterStatusChip = (status: string) => {
    const color = getStatusColor(status);
    const label = getStatusLabel(status);
    return <Chip label={label} color={color} size="small" sx={{ fontWeight: 500 }} />;
  };

  // ============================================================
  //  LOADING STATE
  // ============================================================

  if (isLoading && !accountDetails) {
    return (
      <Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: 400 }}>
        <Box sx={{ textAlign: 'center' }}>
          <Iconify
            icon={'svg-spinners:8-dots-rotate' as any}
            width={48}
            sx={{ animation: 'spin 1s linear infinite' }}
          />
          <Typography sx={{ mt: 2 }}>Loading account details...</Typography>
        </Box>
      </Box>
    );
  }

  if (fetchError) {
    return (
      <Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: 400 }}>
        <Alert severity="error" sx={{ maxWidth: 600 }}>
          <Typography variant="subtitle1" fontWeight={600}>
            Error Loading Data
          </Typography>
          <Typography variant="body2">{fetchError}</Typography>
          <Button variant="outlined" size="small" sx={{ mt: 2 }} onClick={refreshData}>
            Retry
          </Button>
        </Alert>
      </Box>
    );
  }

  if (!accountDetails) {
    return (
      <Box sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: 400 }}>
        <Typography color="text.secondary">No account data found</Typography>
      </Box>
    );
  }

  // ============================================================
  //  IF SHOWING PREVIOUS BALANCE PAGE
  // ============================================================

  if (showPreviousBalancePage) {
    return <PreviousBalancePage onBack={handleBackToSummary} />;
  }

  // ============================================================
  //  ALL APPLETS ARRAY
  // ============================================================

  const applets = [
    previousAccountBalance,
    currentEnrollmentFeeBalance,
    totalCurrentInstallmentBalance,
    otherFeesAccountBalance,
    totalAccountBalance,
    prepaidAccountBalance,
    prepaidTransactionHistory,
    currentInstallmentDues,
    currentOverdueInstallments,
    paymentTransactions,
  ];

  const appletColors = [
    'text.primary',
    'warning.main',
    'error.main',
    'info.main',
    'primary.main',
    'success.main',
    'info.main',
    'warning.main',
    'error.main',
    'info.main',
  ];

  const appletIcons = [
    'eva:clock-outline',
    'eva:book-open-outline',
    'eva:calendar-outline',
    'eva:file-text-outline',
    'eva:pie-chart-2-outline',
    'eva:credit-card-outline',
    'eva:clock-outline',
    'eva:calendar-outline',
    'eva:alert-triangle-outline',
    'eva:file-text-outline',
  ];

  const appletLabels = [
    'Previous Balance',
    'Enrollment Balance',
    'Installment Balance',
    'Other Fees',
    'Total Amount Due',
    'Prepaid Balance',
    'Prepaid History',
    'Current Dues',
    'Overdue',
    'Payment History',
  ];

  // ============================================================
  //  RENDER MAIN CONTENT
  // ============================================================

  return (
    <Box>
      {/* ============================================================
      REFRESH BUTTON
      ============================================================ */}
      <Box sx={{ display: 'flex', justifyContent: 'flex-end', mb: 2 }}>
        <Button
          variant="outlined"
          size="small"
          startIcon={
            <Iconify
              icon={isRefreshing ? 'solar:restart-bold' : 'solar:restart-bold'}
              width={18}
              sx={isRefreshing ? { animation: 'spin 1s linear infinite' } : {}}
            />
          }
          onClick={refreshData}
          disabled={isRefreshing}
          sx={{
            borderRadius: 1.5,
            textTransform: 'none',
            fontWeight: 500,
          }}
        >
          {isRefreshing ? 'Refreshing...' : 'Refresh Data'}
        </Button>
      </Box>

      {/* ============================================================
        ACCOUNT DETAILS CARD - WITH LAST PAYMENT
        ============================================================ */}
      <Paper
        elevation={0}
        sx={{
          p: 3,
          borderRadius: 2,
          border: '1px solid',
          borderColor: 'divider',
          mb: 4,
          bgcolor: (theme) => alpha(theme.palette.primary.main, 0.02),
        }}
      >
        <Stack
          direction={{ xs: 'column', sm: 'row' }}
          spacing={3}
          alignItems={{ xs: 'flex-start', sm: 'center' }}
        >
          <Stack direction="row" spacing={2} alignItems="center" sx={{ flex: 1 }}>
            <Box
              sx={{
                width: 64,
                height: 64,
                borderRadius: '50%',
                bgcolor: (theme) => alpha(theme.palette.primary.main, 0.1),
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                flexShrink: 0,
              }}
            >
              <Iconify
                icon={'eva:person-outline' as any}
                width={36}
                sx={{ color: 'primary.main' }}
              />
            </Box>
            <Box sx={{ minWidth: 0 }}>
              <Typography variant="h6" sx={{ fontWeight: 600 }}>
                {accountDetails.name}
              </Typography>
              <Stack direction="row" spacing={1} flexWrap="wrap" useFlexGap>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  ID: {accountDetails.studentId}
                </Typography>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  •
                </Typography>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  {accountDetails.course}
                </Typography>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  •
                </Typography>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  {accountDetails.yearLevel}
                </Typography>
              </Stack>
              <Stack direction="row" spacing={1} flexWrap="wrap" useFlexGap sx={{ mt: 0.5 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                  School Year: {accountDetails.currentSchoolYear}
                </Typography>
                <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                  •
                </Typography>
                <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                  {accountDetails.college}
                </Typography>
              </Stack>

              {/* Last Payment Confirmation */}
              {!isLoading && lastPayment && getNumber(lastPayment.amount) > 0 && (
                <Box
                  sx={{
                    mt: 1,
                    p: 1,
                    bgcolor: (theme) => alpha(theme.palette.success.main, 0.08),
                    borderRadius: 1,
                    display: 'inline-flex',
                    alignItems: 'center',
                    gap: 1,
                  }}
                >
                  <Iconify
                    icon={'eva:checkmark-circle-2-outline' as any}
                    width={16}
                    sx={{ color: 'success.main' }}
                  />
                  <Typography variant="caption" sx={{ color: 'success.main', fontWeight: 500 }}>
                    Last Payment: {formatCurrency(getNumber(lastPayment.amount))} on{' '}
                    {lastPayment.date || 'N/A'}
                  </Typography>
                </Box>
              )}
            </Box>
          </Stack>

          <Stack
            direction={{ xs: 'column', sm: 'row' }}
            spacing={1}
            alignItems={{ xs: 'flex-start', sm: 'center' }}
            sx={{ flexShrink: 0 }}
          >
            <Chip
              label={accountDetails.status}
              color={accountDetails.status === 'Active' ? 'success' : 'default'}
              size="small"
              sx={{ fontWeight: 500 }}
            />
            <Button
              variant="outlined"
              size="small"
              startIcon={<Iconify icon={'eva:eye-outline' as any} width={18} />}
              onClick={handleAccountModalOpen}
              sx={{
                borderRadius: 1.5,
                textTransform: 'none',
                fontWeight: 500,
              }}
            >
              View Full Details
            </Button>
          </Stack>
        </Stack>
      </Paper>

      {/* ============================================================
        STATEMENT HEADER
        ============================================================ */}
      <Paper
        elevation={0}
        sx={{
          p: 3,
          mb: 3,
          borderRadius: 2,
          border: '1px solid',
          borderColor: 'divider',
          bgcolor: (theme) => alpha(theme.palette.primary.main, 0.03),
        }}
      >
        <Stack
          direction={{ xs: 'column', md: 'row' }}
          spacing={3}
          alignItems={{ xs: 'flex-start', md: 'center' }}
        >
          <Box>
            <Typography
              variant="caption"
              sx={{ color: 'text.secondary', fontWeight: 600, letterSpacing: 1 }}
            >
              STATEMENT OF ACCOUNT
            </Typography>
            <Typography
              variant="h3"
              sx={{
                fontWeight: 700,
                color: getNumber(totalAccountBalance.total) > 0 ? 'error.main' : 'success.main',
                mt: 0.5,
              }}
            >
              {totalAccountBalance.formatted}
            </Typography>
            <Typography variant="body2" sx={{ color: 'text.secondary' }}>
              As of{' '}
              {new Date().toLocaleDateString('en-PH', {
                month: 'long',
                day: 'numeric',
                year: 'numeric',
              })}
            </Typography>
          </Box>

          <Stack
            direction="row"
            spacing={4}
            divider={<Divider orientation="vertical" flexItem />}
            sx={{ flexWrap: 'wrap', gap: 2 }}
          >
            <Box>
              <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                Overdue
              </Typography>
              <Typography
                variant="h6"
                sx={{
                  fontWeight: 700,
                  color:
                    getNumber(currentOverdueInstallments.total) > 0
                      ? 'error.main'
                      : 'text.secondary',
                }}
              >
                {currentOverdueInstallments.formatted}
              </Typography>
            </Box>
            <Box>
              <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                Current Dues
              </Typography>
              <Typography
                variant="h6"
                sx={{
                  fontWeight: 700,
                  color:
                    getNumber(currentInstallmentDues.total) > 0 ? 'warning.main' : 'text.secondary',
                }}
              >
                {currentInstallmentDues.formatted}
              </Typography>
            </Box>
            <Box>
              <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                Prepaid Balance
              </Typography>
              <Typography
                variant="h6"
                sx={{
                  fontWeight: 700,
                  color:
                    getNumber(prepaidAccountBalance.total) > 0 ? 'success.main' : 'text.secondary',
                }}
              >
                {prepaidAccountBalance.formatted}
              </Typography>
            </Box>
          </Stack>
        </Stack>
      </Paper>

      {/* ============================================================
        BALANCE FORWARD SECTION
        ============================================================ */}
      <Paper
        elevation={0}
        sx={{
          p: 2,
          mb: 3,
          borderRadius: 2,
          border: '1px solid',
          borderColor: 'divider',
          bgcolor: (theme) => alpha(theme.palette.grey[100], 0.5),
        }}
      >
        <Typography
          variant="caption"
          sx={{ color: 'text.secondary', fontWeight: 600, mb: 1.5, display: 'block' }}
        >
          BALANCE FORWARD
        </Typography>
        <Stack
          direction={{ xs: 'column', sm: 'row' }}
          spacing={2}
          divider={
            <Divider
              orientation="vertical"
              flexItem
              sx={{ display: { xs: 'none', sm: 'block' } }}
            />
          }
        >
          <Box sx={{ flex: 1 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Balance Forward (Previous SY)
            </Typography>
            <Typography variant="h6" sx={{ fontWeight: 600, color: 'text.primary' }}>
              {previousAccountBalance.formatted}
            </Typography>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              {previousAccountBalance.count} record(s)
            </Typography>
          </Box>
          <Box sx={{ flex: 1 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Current Charges (SY {currentSchoolYear})
            </Typography>
            <Typography variant="h6" sx={{ fontWeight: 600, color: 'warning.main' }}>
              {formatCurrency(currentCharges)}
            </Typography>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Enrollment + Installment + Other Fees
            </Typography>
          </Box>
          <Box sx={{ flex: 1, textAlign: { sm: 'right' } }}>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Total Amount Due
            </Typography>
            <Typography variant="h5" sx={{ fontWeight: 700, color: 'error.main' }}>
              {totalAccountBalance.formatted}
            </Typography>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Previous + Current Charges
            </Typography>
          </Box>
        </Stack>
      </Paper>

      {/* ============================================================
        CURRENT DUES ALERT
        ============================================================ */}
      {!isLoading && currentInstallmentDues.records.length > 0 && (
        <Alert
          severity="warning"
          icon={<Iconify icon={'eva:clock-outline' as any} />}
          sx={{ mb: 3, borderRadius: 2 }}
        >
          <Stack
            direction="row"
            justifyContent="space-between"
            alignItems="center"
            flexWrap="wrap"
            gap={1}
          >
            <Box>
              <Typography variant="body2" sx={{ fontWeight: 600 }}>
                ⏰ Upcoming Payment Due
              </Typography>
              <Typography variant="caption" sx={{ display: 'block' }}>
                You have {currentInstallmentDues.count} installment payment(s) due soon. Next due:{' '}
                {currentInstallmentDues.records[0]?.due_date || 'N/A'}
              </Typography>
            </Box>
            <Button
              size="small"
              variant="contained"
              color="warning"
              onClick={() => handleAppletClick(currentInstallmentDues)}
              sx={{ borderRadius: 1.5, textTransform: 'none', flexShrink: 0 }}
            >
              View Dues
            </Button>
          </Stack>
        </Alert>
      )}

      {/* ============================================================
        STATISTICAL APPLETS
        ============================================================ */}
      <Typography variant="h6" sx={{ fontWeight: 600, mb: 3 }}>
        Account Balance Summary
      </Typography>

      <Grid container spacing={2} sx={{ mb: 4 }}>
        {applets.map((applet, index) => (
          <Grid key={index} size={{ xs: 12, sm: 6, md: 3 }}>
            {isLoading ? (
              <Card sx={{ borderRadius: 2, border: '1px solid', borderColor: 'divider' }}>
                <CardContent>
                  <Skeleton variant="text" width={100} height={20} />
                  <Skeleton variant="text" width={80} height={32} sx={{ mt: 1 }} />
                  <Skeleton variant="text" width={120} height={16} sx={{ mt: 0.5 }} />
                </CardContent>
              </Card>
            ) : (
              <Card
                sx={{
                  cursor: 'pointer',
                  borderRadius: 2,
                  border: '1px solid',
                  borderColor: 'divider',
                  transition: 'all 0.2s',
                  '&:hover': {
                    boxShadow: 4,
                    borderColor: (theme) => alpha(theme.palette.primary.main, 0.5),
                    transform: 'translateY(-2px)',
                  },
                }}
                onClick={() => handleAppletClick(applet)}
              >
                <CardContent>
                  <Stack direction="row" justifyContent="space-between" alignItems="flex-start">
                    <Stack direction="row" spacing={1} alignItems="center">
                      <Iconify
                        icon={appletIcons[index] as any}
                        width={18}
                        sx={{ color: appletColors[index] }}
                      />
                      <Typography
                        variant="caption"
                        sx={{ color: 'text.secondary', fontWeight: 500 }}
                      >
                        {appletLabels[index]}
                      </Typography>
                    </Stack>
                    <Iconify
                      icon={'eva:arrow-ios-forward-outline' as any}
                      width={16}
                      sx={{ color: 'text.secondary' }}
                    />
                  </Stack>

                  <Typography
                    variant="h6"
                    sx={{
                      fontWeight: 700,
                      mt: 1,
                      color: appletColors[index],
                      fontSize: index === 4 ? '1.5rem' : '1.25rem',
                    }}
                  >
                    {applet.formatted}
                  </Typography>

                  <Typography
                    variant="caption"
                    sx={{ color: 'text.secondary', display: 'block', mt: 0.5 }}
                  >
                    {applet.breakdown}
                  </Typography>
                </CardContent>
              </Card>
            )}
          </Grid>
        ))}
      </Grid>

      {/* ============================================================
        CURRENT SEMESTER ALERT
        ============================================================ */}
      {isLoading ? (
        <Box sx={{ mb: 3 }}>
          <Skeleton variant="rectangular" height={80} sx={{ borderRadius: 2 }} />
        </Box>
      ) : (
        currentSemester && (
          <Alert
            severity={currentSemester.status === 'partial' ? 'warning' : 'error'}
            sx={{
              mb: 3,
              borderRadius: 2,
              width: '100%',
              '& .MuiAlert-message': {
                width: '100%',
              },
            }}
            icon={
              currentSemester.status === 'partial' ? (
                <Iconify icon={'eva:clock-outline' as any} />
              ) : (
                <Iconify icon={'eva:alert-triangle-outline' as any} />
              )
            }
          >
            <Box
              sx={{
                display: 'flex',
                justifyContent: 'space-between',
                alignItems: 'center',
                width: '100%',
                gap: 2,
              }}
            >
              <Box sx={{ flex: 1 }}>
                <Typography variant="body2" sx={{ fontWeight: 600 }}>
                  {currentSemester.name} {currentSemester.school_year}
                </Typography>
                <Typography variant="caption" sx={{ display: 'block' }}>
                  Balance: {formatCurrency(getNumber(currentSemester.balance))}
                  {getNumber(currentSemester.subjects?.length) > 0 &&
                    ` • ${currentSemester.subjects.length} subjects`}
                  {getNumber(currentSemester.total_units) > 0 &&
                    ` • ${getNumber(currentSemester.total_units)} units`}
                </Typography>
              </Box>
              <Button
                size="small"
                variant="contained"
                color={currentSemester.status === 'partial' ? 'warning' : 'error'}
                onClick={() => handleSemesterModalOpen(currentSemester)}
                sx={{
                  borderRadius: 1.5,
                  textTransform: 'none',
                  whiteSpace: 'nowrap',
                  flexShrink: 0,
                }}
              >
                View Semester Details
              </Button>
            </Box>
          </Alert>
        )
      )}

      {/* ============================================================
        TABS
        ============================================================ */}
      <Box sx={{ borderBottom: 1, borderColor: 'divider', mb: 3 }}>
        <Tabs value={tabValue} onChange={handleTabChange} aria-label="account tabs">
          <Tab label="Semesters" />
          <Tab label="Transactions" />
          <Tab label="Payment History" />
        </Tabs>
      </Box>

      {/* ============================================================
        TAB 0: SEMESTERS
        ============================================================ */}
      {tabValue === 0 && (
        <>
          <Box sx={{ mb: 3 }}>
            <FormControl size="small" sx={{ minWidth: 200 }}>
              <Select value={filterSchoolYear} onChange={handleFilterSchoolYearChange} displayEmpty>
                <MenuItem value="all">All School Years</MenuItem>
                {schoolYears
                  .filter((y: any) => y !== 'all')
                  .map((year: any) => (
                    <MenuItem key={year} value={year}>
                      {year}
                    </MenuItem>
                  ))}
              </Select>
            </FormControl>
          </Box>

          <Grid container spacing={3}>
            {isLoading ? (
              <>
                {[1, 2, 3, 4].map((item) => (
                  <Grid key={item} size={{ xs: 12, md: 6 }}>
                    <Card sx={{ borderRadius: 2, border: '1px solid', borderColor: 'divider' }}>
                      <CardContent>
                        <Skeleton variant="text" width={200} height={28} />
                        <Skeleton variant="text" width={150} height={20} sx={{ mt: 1 }} />
                        <Divider sx={{ my: 2 }} />
                        <Skeleton variant="text" width="100%" height={20} />
                        <Skeleton variant="text" width="100%" height={20} />
                        <Skeleton variant="text" width="100%" height={20} />
                        <Box sx={{ mt: 2 }}>
                          <Skeleton variant="rectangular" height={36} sx={{ borderRadius: 1.5 }} />
                        </Box>
                      </CardContent>
                    </Card>
                  </Grid>
                ))}
              </>
            ) : (
              filteredSemesters.map((semester: any) => (
                <Grid key={semester.id} size={{ xs: 12, md: 6 }}>
                  <Card
                    sx={{
                      borderRadius: 2,
                      border: '1px solid',
                      borderColor: 'divider',
                      transition: 'all 0.2s',
                      '&:hover': {
                        boxShadow: 2,
                        borderColor: (theme) => alpha(theme.palette.primary.main, 0.3),
                      },
                    }}
                  >
                    <CardContent>
                      <Stack direction="row" justifyContent="space-between" alignItems="flex-start">
                        <Box>
                          <Typography variant="h6" sx={{ fontWeight: 600 }}>
                            {semester.name} {semester.school_year}
                          </Typography>
                          <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                            {semester.subjects?.length || 0} subjects • {semester.total_units || 0}{' '}
                            units
                          </Typography>
                        </Box>
                        {getSemesterStatusChip(semester.status)}
                      </Stack>

                      <Divider sx={{ my: 2 }} />

                      <Box sx={{ mb: 2 }}>
                        <Stack direction="row" justifyContent="space-between" sx={{ mb: 0.5 }}>
                          <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                            Total Fee
                          </Typography>
                          <Typography variant="body2" sx={{ fontWeight: 600 }}>
                            {formatCurrency(getNumber(semester.total_fee))}
                          </Typography>
                        </Stack>
                        <Stack direction="row" justifyContent="space-between" sx={{ mb: 0.5 }}>
                          <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                            Amount Paid
                          </Typography>
                          <Typography
                            variant="body2"
                            sx={{ fontWeight: 600, color: 'success.main' }}
                          >
                            {formatCurrency(getNumber(semester.amount_paid))}
                          </Typography>
                        </Stack>
                        <Stack direction="row" justifyContent="space-between">
                          <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                            Balance
                          </Typography>
                          <Typography
                            variant="body2"
                            sx={{
                              fontWeight: 700,
                              color:
                                getNumber(semester.balance) > 0 ? 'error.main' : 'success.main',
                            }}
                          >
                            {formatCurrency(getNumber(semester.balance))}
                          </Typography>
                        </Stack>
                      </Box>

                      <Button
                        fullWidth
                        size="small"
                        variant="outlined"
                        onClick={() => handleSemesterModalOpen(semester)}
                        startIcon={<Iconify icon={'eva:eye-outline' as any} width={16} />}
                        sx={{ borderRadius: 1.5, textTransform: 'none' }}
                      >
                        View Details
                      </Button>
                    </CardContent>
                  </Card>
                </Grid>
              ))
            )}
          </Grid>
        </>
      )}

      {/* ============================================================
        TAB 1: TRANSACTIONS - WITH RUNNING BALANCE
        ============================================================ */}
      {tabValue === 1 && (
        <>
          <Paper
            elevation={0}
            sx={{
              p: 3,
              borderRadius: 2,
              border: '1px solid',
              borderColor: 'divider',
              mb: 3,
            }}
          >
            <Stack
              direction={{ xs: 'column', sm: 'row' }}
              spacing={2}
              alignItems={{ xs: 'stretch', sm: 'center' }}
            >
              <TextField
                placeholder="Search by description or reference..."
                value={searchTerm}
                onChange={handleSearchChange}
                size="small"
                sx={{ flexGrow: 1 }}
                InputProps={{
                  startAdornment: (
                    <InputAdornment position="start">
                      <Iconify icon={'eva:search-outline' as any} width={20} />
                    </InputAdornment>
                  ),
                }}
              />

              <FormControl size="small" sx={{ minWidth: 150 }}>
                <Select value={filterStatus} onChange={handleFilterStatusChange} displayEmpty>
                  <MenuItem value="all">All Status</MenuItem>
                  <MenuItem value="paid">Paid</MenuItem>
                  <MenuItem value="pending">Pending</MenuItem>
                  <MenuItem value="overdue">Overdue</MenuItem>
                  <MenuItem value="completed">Completed</MenuItem>
                </Select>
              </FormControl>

              <FormControl size="small" sx={{ minWidth: 180 }}>
                <Select
                  value={filterSchoolYear}
                  onChange={handleFilterSchoolYearChange}
                  displayEmpty
                >
                  <MenuItem value="all">All School Years</MenuItem>
                  {schoolYears
                    .filter((y: any) => y !== 'all')
                    .map((year: any) => (
                      <MenuItem key={year} value={year}>
                        {year}
                      </MenuItem>
                    ))}
                </Select>
              </FormControl>
            </Stack>
          </Paper>

          <Paper
            elevation={0}
            sx={{
              borderRadius: 2,
              border: '1px solid',
              borderColor: 'divider',
              overflow: 'hidden',
            }}
          >
            <TableContainer>
              <Table>
                <TableHead>
                  <TableRow sx={{ bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04) }}>
                    <TableCell sx={{ fontWeight: 600 }}>Date</TableCell>
                    <TableCell sx={{ fontWeight: 600 }}>Description</TableCell>
                    <TableCell sx={{ fontWeight: 600 }}>School Year</TableCell>
                    <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>Amount</TableCell>
                    <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>
                      Running Balance
                    </TableCell>
                    <TableCell sx={{ fontWeight: 600 }}>Status</TableCell>
                    <TableCell sx={{ fontWeight: 600, textAlign: 'center' }}>Action</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {isLoading ? (
                    <>
                      {[1, 2, 3, 4, 5].map((item) => (
                        <TableRow key={item}>
                          <TableCell>
                            <Skeleton variant="text" width={100} />
                          </TableCell>
                          <TableCell>
                            <Skeleton variant="text" width={150} />
                          </TableCell>
                          <TableCell>
                            <Skeleton variant="text" width={80} />
                          </TableCell>
                          <TableCell>
                            <Skeleton variant="text" width={80} sx={{ mx: 'auto' }} />
                          </TableCell>
                          <TableCell>
                            <Skeleton variant="text" width={80} sx={{ mx: 'auto' }} />
                          </TableCell>
                          <TableCell>
                            <Skeleton
                              variant="rectangular"
                              width={60}
                              height={24}
                              sx={{ borderRadius: 1 }}
                            />
                          </TableCell>
                          <TableCell align="center">
                            <Skeleton
                              variant="circular"
                              width={32}
                              height={32}
                              sx={{ mx: 'auto' }}
                            />
                          </TableCell>
                        </TableRow>
                      ))}
                    </>
                  ) : paginatedTransactions.length === 0 ? (
                    <TableRow>
                      <TableCell colSpan={7} align="center" sx={{ py: 8 }}>
                        <Box
                          sx={{ display: 'flex', flexDirection: 'column', alignItems: 'center' }}
                        >
                          <Iconify
                            icon={'eva:file-text-outline' as any}
                            width={48}
                            sx={{ color: 'text.disabled', mb: 2 }}
                          />
                          <Typography variant="body2" color="text.secondary">
                            No transactions found
                          </Typography>
                        </Box>
                      </TableCell>
                    </TableRow>
                  ) : (
                    paginatedTransactions.map((transaction: any) => (
                      <TableRow key={transaction.id} hover>
                        <TableCell>{transaction.date}</TableCell>
                        <TableCell>
                          <Typography variant="body2">{transaction.description}</Typography>
                          {transaction.category && (
                            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                              {transaction.category}
                            </Typography>
                          )}
                        </TableCell>
                        <TableCell>{transaction.school_year || '-'}</TableCell>
                        <TableCell
                          align="right"
                          sx={{
                            fontWeight: 600,
                            color:
                              getNumber(transaction.amount) < 0 ? 'error.main' : 'success.main',
                          }}
                        >
                          {formatCurrency(getNumber(transaction.amount))}
                        </TableCell>
                        <TableCell
                          align="right"
                          sx={{
                            fontWeight: 600,
                            color:
                              getNumber(transaction.running_balance) > 0
                                ? 'error.main'
                                : 'success.main',
                          }}
                        >
                          {formatCurrency(getNumber(transaction.running_balance))}
                        </TableCell>
                        <TableCell>
                          <Chip
                            label={getStatusLabel(transaction.status)}
                            color={getStatusColor(transaction.status)}
                            size="small"
                            sx={{ fontWeight: 500 }}
                          />
                        </TableCell>
                        <TableCell align="center">
                          <Tooltip title="View Details">
                            <IconButton
                              size="small"
                              onClick={() => handleTransactionModalOpen(transaction)}
                              sx={{
                                color: 'primary.main',
                                '&:hover': {
                                  bgcolor: (theme) => alpha(theme.palette.primary.main, 0.1),
                                },
                              }}
                            >
                              <Iconify icon={'eva:eye-outline' as any} width={18} />
                            </IconButton>
                          </Tooltip>
                        </TableCell>
                      </TableRow>
                    ))
                  )}
                </TableBody>
              </Table>
            </TableContainer>

            {!isLoading && (
              <TablePagination
                rowsPerPageOptions={[5, 10, 25]}
                component="div"
                count={filteredTransactions.length}
                rowsPerPage={rowsPerPage}
                page={page}
                onPageChange={handleChangePage}
                onRowsPerPageChange={handleChangeRowsPerPage}
              />
            )}
          </Paper>
        </>
      )}

      {/* ============================================================
        TAB 2: PAYMENT HISTORY
        ============================================================ */}
      {tabValue === 2 && (
        <Paper
          elevation={0}
          sx={{
            borderRadius: 2,
            border: '1px solid',
            borderColor: 'divider',
            overflow: 'hidden',
          }}
        >
          <TableContainer>
            <Table>
              <TableHead>
                <TableRow sx={{ bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04) }}>
                  <TableCell sx={{ fontWeight: 600 }}>Date</TableCell>
                  <TableCell sx={{ fontWeight: 600 }}>Reference</TableCell>
                  <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>Amount</TableCell>
                  <TableCell sx={{ fontWeight: 600 }}>Payment Method</TableCell>
                  <TableCell sx={{ fontWeight: 600 }}>Semester</TableCell>
                  <TableCell sx={{ fontWeight: 600 }}>Status</TableCell>
                </TableRow>
              </TableHead>
              <TableBody>
                {isLoading ? (
                  <>
                    {[1, 2, 3, 4, 5].map((item) => (
                      <TableRow key={item}>
                        <TableCell>
                          <Skeleton variant="text" width={100} />
                        </TableCell>
                        <TableCell>
                          <Skeleton variant="text" width={120} />
                        </TableCell>
                        <TableCell>
                          <Skeleton variant="text" width={80} sx={{ mx: 'auto' }} />
                        </TableCell>
                        <TableCell>
                          <Skeleton
                            variant="rectangular"
                            width={70}
                            height={24}
                            sx={{ borderRadius: 1 }}
                          />
                        </TableCell>
                        <TableCell>
                          <Skeleton variant="text" width={100} />
                        </TableCell>
                        <TableCell>
                          <Skeleton
                            variant="rectangular"
                            width={60}
                            height={24}
                            sx={{ borderRadius: 1 }}
                          />
                        </TableCell>
                      </TableRow>
                    ))}
                  </>
                ) : paymentHistoryData.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={6} align="center" sx={{ py: 8 }}>
                      <Box sx={{ display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                        <Iconify
                          icon={'eva:file-text-outline' as any}
                          width={48}
                          sx={{ color: 'text.disabled', mb: 2 }}
                        />
                        <Typography variant="body2" color="text.secondary">
                          No payment history found
                        </Typography>
                      </Box>
                    </TableCell>
                  </TableRow>
                ) : (
                  paymentHistoryData.map((payment: any) => {
                    const semester = semestersData.find((s: any) => s.id === payment.semester_id);
                    return (
                      <TableRow key={payment.id} hover>
                        <TableCell>{payment.date}</TableCell>
                        <TableCell>
                          <Typography variant="caption" sx={{ fontFamily: 'monospace' }}>
                            {payment.reference}
                          </Typography>
                        </TableCell>
                        <TableCell align="right" sx={{ fontWeight: 600, color: 'success.main' }}>
                          {formatCurrency(getNumber(payment.amount))}
                        </TableCell>
                        <TableCell>
                          <Chip
                            label={payment.method}
                            size="small"
                            variant="outlined"
                            sx={{ fontWeight: 500 }}
                          />
                        </TableCell>
                        <TableCell>
                          {semester ? `${semester.name} ${semester.school_year}` : '-'}
                        </TableCell>
                        <TableCell>
                          <Chip
                            label={getStatusLabel(payment.status)}
                            color={getStatusColor(payment.status)}
                            size="small"
                            sx={{ fontWeight: 500 }}
                          />
                        </TableCell>
                      </TableRow>
                    );
                  })
                )}
              </TableBody>
            </Table>
          </TableContainer>
        </Paper>
      )}

      {/* ============================================================
        APPLET DETAILS DIALOG - VERTICAL RECEIPT STYLE
        ============================================================ */}
      <Dialog
        open={appletDialogOpen}
        onClose={handleAppletDialogClose}
        maxWidth="md"
        fullWidth
        PaperProps={{
          sx: {
            borderRadius: 2,
          },
        }}
      >
        <DialogTitle sx={{ borderBottom: '1px solid', borderColor: 'divider' }}>
          <Stack direction="row" justifyContent="space-between" alignItems="center">
            <Box>
              <Typography variant="h6" sx={{ fontWeight: 600 }}>
                {selectedApplet?.label || 'Details'}
              </Typography>
              <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                {selectedApplet?.description || ''}
              </Typography>
            </Box>
            <IconButton onClick={handleAppletDialogClose} size="small">
              <Iconify icon={'eva:close-outline' as any} width={24} />
            </IconButton>
          </Stack>
        </DialogTitle>
        <DialogContent dividers>
          {isLoading ? (
            <Box sx={{ py: 4 }}>
              <Skeleton variant="rectangular" height={300} sx={{ borderRadius: 1 }} />
            </Box>
          ) : !selectedApplet ? (
            <Box sx={{ textAlign: 'center', py: 4 }}>
              <Iconify
                icon={'eva:file-text-outline' as any}
                width={48}
                sx={{ color: 'text.disabled', mb: 2 }}
              />
              <Typography variant="body2" color="text.secondary">
                No data available
              </Typography>
            </Box>
          ) : selectedApplet?.records?.length === 0 ? (
            <Box sx={{ textAlign: 'center', py: 4 }}>
              <Iconify
                icon={'eva:file-text-outline' as any}
                width={48}
                sx={{ color: 'text.disabled', mb: 2 }}
              />
              <Typography variant="body2" color="text.secondary">
                No records found
              </Typography>
            </Box>
          ) : (
            <>
              {/* Total Summary */}
              <Box
                sx={{
                  p: 2,
                  mb: 3,
                  bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04),
                  borderRadius: 2,
                  display: 'flex',
                  justifyContent: 'space-between',
                  alignItems: 'center',
                  flexWrap: 'wrap',
                  gap: 1,
                }}
              >
                <Typography variant="subtitle2" sx={{ fontWeight: 600 }}>
                  Total {selectedApplet?.label}:
                </Typography>
                <Typography variant="h6" sx={{ fontWeight: 700, color: 'primary.main' }}>
                  {selectedApplet?.formatted || '₱0.00'}
                </Typography>
              </Box>

              {/* Breakdown */}
              <Typography
                variant="caption"
                sx={{ color: 'text.secondary', display: 'block', mb: 2 }}
              >
                {selectedApplet?.breakdown || ''}
              </Typography>

              {/* Vertical Receipt-Style Records */}
              <Box sx={{ mt: 2 }}>
                {selectedApplet.records.map((record: any, index: number) => {
                  const columns = selectedApplet.columns || [];
                  const isLast = index === selectedApplet.records.length - 1;

                  return (
                    <Box key={index}>
                      <Paper
                        elevation={0}
                        sx={{
                          p: 2,
                          mb: 2,
                          border: '1px solid',
                          borderColor: 'divider',
                          borderRadius: 1,
                          bgcolor: (theme) => alpha(theme.palette.background.default, 0.5),
                        }}
                      >
                        <Stack spacing={1.5}>
                          {columns.map((col: any) => {
                            const value = record[col.key];
                            const isCurrency = col.isCurrency || false;
                            const isStatus = col.isStatus || false;

                            if (isStatus) {
                              return (
                                <Stack
                                  key={col.key}
                                  direction="row"
                                  justifyContent="space-between"
                                  alignItems="center"
                                >
                                  <Typography
                                    variant="body2"
                                    sx={{ color: 'text.secondary', fontWeight: 500 }}
                                  >
                                    {col.label}:
                                  </Typography>
                                  <Chip
                                    label={getStatusLabel(value)}
                                    color={getStatusColor(value)}
                                    size="small"
                                    sx={{ fontWeight: 500 }}
                                  />
                                </Stack>
                              );
                            }

                            return (
                              <Stack
                                key={col.key}
                                direction="row"
                                justifyContent="space-between"
                                alignItems="center"
                              >
                                <Typography
                                  variant="body2"
                                  sx={{ color: 'text.secondary', fontWeight: 500 }}
                                >
                                  {col.label}:
                                </Typography>
                                <Typography
                                  variant="body2"
                                  sx={{
                                    fontWeight: isCurrency ? 600 : 'normal',
                                    color:
                                      isCurrency && col.key === 'account_balance' && value > 0
                                        ? 'error.main'
                                        : isCurrency && col.key === 'paid_amount' && value > 0
                                          ? 'success.main'
                                          : isCurrency && col.key === 'total_amount'
                                            ? 'primary.main'
                                            : 'text.primary',
                                    fontFamily: isCurrency ? 'monospace' : 'inherit',
                                  }}
                                >
                                  {typeof value === 'number' && isCurrency
                                    ? formatCurrency(value)
                                    : value || '-'}
                                </Typography>
                              </Stack>
                            );
                          })}
                        </Stack>
                      </Paper>
                      {!isLast && <Divider sx={{ my: 1 }} />}
                    </Box>
                  );
                })}
              </Box>
            </>
          )}
        </DialogContent>
        <DialogActions sx={{ p: 2 }}>
          <Button
            variant="contained"
            onClick={handleAppletDialogClose}
            sx={{ borderRadius: 1.5, textTransform: 'none' }}
          >
            Close
          </Button>
        </DialogActions>
      </Dialog>

      {/* ============================================================
        ACCOUNT DETAILS MODAL
        ============================================================ */}
      <ModalDialogContent
        title="Account Details"
        open={accountModalOpen}
        handleDialogClose={handleAccountModalClose}
        customActions={
          <Button
            variant="outlined"
            onClick={handleAccountModalClose}
            sx={{ borderRadius: 1.5, textTransform: 'none' }}
          >
            Close
          </Button>
        }
        maxWidth={600}
      >
        <Grid container spacing={2.5}>
          <Grid size={12}>
            <Box
              sx={{
                display: 'flex',
                alignItems: 'center',
                gap: 2,
                mb: 3,
                p: 2,
                bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04),
                borderRadius: 2,
              }}
            >
              <Box
                sx={{
                  width: 64,
                  height: 64,
                  borderRadius: '50%',
                  bgcolor: (theme) => alpha(theme.palette.primary.main, 0.1),
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                }}
              >
                <Iconify
                  icon={'eva:person-outline' as any}
                  width={36}
                  sx={{ color: 'primary.main' }}
                />
              </Box>
              <Box>
                <Typography variant="h6" sx={{ fontWeight: 600 }}>
                  {accountDetails.name}
                </Typography>
                <Typography variant="body2" sx={{ color: 'text.secondary' }}>
                  {accountDetails.studentId}
                </Typography>
              </Box>
            </Box>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Student ID
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.studentId}
            </Typography>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Status
            </Typography>
            <Box sx={{ mt: 0.5 }}>
              <Chip
                label={accountDetails.status}
                color="success"
                size="small"
                sx={{ fontWeight: 500 }}
              />
            </Box>
          </Grid>

          <Grid size={12}>
            <Divider />
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Program
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.program}
            </Typography>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              College
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.college}
            </Typography>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Course
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.course}
            </Typography>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Year Level
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.yearLevel}
            </Typography>
          </Grid>

          <Grid size={12}>
            <Divider />
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Current School Year
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.currentSchoolYear}
            </Typography>
          </Grid>

          <Grid size={12}>
            <Divider />
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Email
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.email}
            </Typography>
          </Grid>

          <Grid size={{ xs: 12, sm: 6 }}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Contact Number
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.contact}
            </Typography>
          </Grid>

          <Grid size={12}>
            <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
              Address
            </Typography>
            <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
              {accountDetails.address}
            </Typography>
          </Grid>
        </Grid>
      </ModalDialogContent>

      {/* ============================================================
        TRANSACTION DETAILS MODAL
        ============================================================ */}
      <ModalDialogContent
        title="Transaction Details"
        open={transactionModalOpen}
        handleDialogClose={handleTransactionModalClose}
        customActions={(handleClose: any) => (
          <>
            <Button
              variant="outlined"
              onClick={handleClose}
              sx={{ borderRadius: 1.5, textTransform: 'none' }}
            >
              Close
            </Button>
            <Button
              variant="contained"
              startIcon={<Iconify icon={'eva:printer-outline' as any} width={18} />}
              sx={{ borderRadius: 1.5, textTransform: 'none' }}
            >
              Print Receipt
            </Button>
          </>
        )}
        maxWidth={700}
      >
        {selectedTransaction && (
          <Grid container spacing={2}>
            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Description
              </Typography>
              <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
                {selectedTransaction.description}
              </Typography>
            </Grid>

            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Reference
              </Typography>
              <Typography
                variant="body2"
                sx={{ fontWeight: 500, mt: 0.5, fontFamily: 'monospace' }}
              >
                {selectedTransaction.reference}
              </Typography>
            </Grid>

            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Date
              </Typography>
              <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
                {selectedTransaction.date}
              </Typography>
            </Grid>

            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Amount
              </Typography>
              <Typography
                variant="body2"
                sx={{
                  fontWeight: 700,
                  mt: 0.5,
                  color: getNumber(selectedTransaction.amount) < 0 ? 'error.main' : 'success.main',
                }}
              >
                {formatCurrency(getNumber(selectedTransaction.amount))}
              </Typography>
            </Grid>

            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Running Balance
              </Typography>
              <Typography
                variant="body2"
                sx={{
                  fontWeight: 700,
                  mt: 0.5,
                  color:
                    getNumber(selectedTransaction.running_balance) > 0
                      ? 'error.main'
                      : 'success.main',
                }}
              >
                {formatCurrency(getNumber(selectedTransaction.running_balance))}
              </Typography>
            </Grid>

            <Grid size={{ xs: 12, sm: 6 }}>
              <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                Status
              </Typography>
              <Box sx={{ mt: 0.5 }}>
                <Chip
                  label={getStatusLabel(selectedTransaction.status)}
                  color={getStatusColor(selectedTransaction.status)}
                  size="small"
                  sx={{ fontWeight: 500 }}
                />
              </Box>
            </Grid>

            {selectedTransaction.category && (
              <Grid size={{ xs: 12, sm: 6 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Category
                </Typography>
                <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
                  {selectedTransaction.category}
                </Typography>
              </Grid>
            )}

            {selectedTransaction.school_year && (
              <Grid size={{ xs: 12, sm: 6 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  School Year
                </Typography>
                <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
                  {selectedTransaction.school_year}
                </Typography>
              </Grid>
            )}

            {selectedTransaction.due_date && (
              <Grid size={{ xs: 12, sm: 6 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Due Date
                </Typography>
                <Typography variant="body2" sx={{ fontWeight: 500, mt: 0.5 }}>
                  {selectedTransaction.due_date}
                </Typography>
              </Grid>
            )}
          </Grid>
        )}
      </ModalDialogContent>

      {/* ============================================================
        SEMESTER DETAILS MODAL
        ============================================================ */}
      <ModalDialogContent
        title={`${selectedSemester?.name || ''} ${selectedSemester?.school_year || ''}`}
        open={semesterModalOpen}
        handleDialogClose={handleSemesterModalClose}
        customActions={(handleClose: any) => (
          <Button
            variant="outlined"
            onClick={handleClose}
            sx={{ borderRadius: 1.5, textTransform: 'none' }}
          >
            Close
          </Button>
        )}
        maxWidth={800}
      >
        {selectedSemester && (
          <>
            <Grid container spacing={2} sx={{ mb: 3 }}>
              <Grid size={{ xs: 6, sm: 3 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Total Fee
                </Typography>
                <Typography variant="body1" sx={{ fontWeight: 600 }}>
                  {formatCurrency(getNumber(selectedSemester.total_fee))}
                </Typography>
              </Grid>
              <Grid size={{ xs: 6, sm: 3 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Amount Paid
                </Typography>
                <Typography variant="body1" sx={{ fontWeight: 600, color: 'success.main' }}>
                  {formatCurrency(getNumber(selectedSemester.amount_paid))}
                </Typography>
              </Grid>
              <Grid size={{ xs: 6, sm: 3 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Balance
                </Typography>
                <Typography
                  variant="body1"
                  sx={{
                    fontWeight: 700,
                    color: getNumber(selectedSemester.balance) > 0 ? 'error.main' : 'success.main',
                  }}
                >
                  {formatCurrency(getNumber(selectedSemester.balance))}
                </Typography>
              </Grid>
              <Grid size={{ xs: 6, sm: 3 }}>
                <Typography variant="caption" sx={{ color: 'text.secondary', fontWeight: 500 }}>
                  Status
                </Typography>
                <Box sx={{ mt: 0.5 }}>{getSemesterStatusChip(selectedSemester.status)}</Box>
              </Grid>
            </Grid>

            <Divider sx={{ mb: 2 }} />

            <Typography variant="subtitle2" sx={{ fontWeight: 600, mb: 1.5 }}>
              Fee Breakdown
            </Typography>
            <Grid container spacing={2} sx={{ mb: 3 }}>
              <Grid size={{ xs: 12, sm: 4 }}>
                <Paper
                  sx={{
                    p: 2,
                    bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04),
                    borderRadius: 2,
                  }}
                >
                  <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                    Tuition Fee
                  </Typography>
                  <Typography variant="body2" sx={{ fontWeight: 600 }}>
                    {formatCurrency(getNumber(selectedSemester.tuition_fee))}
                  </Typography>
                </Paper>
              </Grid>
              <Grid size={{ xs: 12, sm: 4 }}>
                <Paper
                  sx={{
                    p: 2,
                    bgcolor: (theme) => alpha(theme.palette.warning.main, 0.04),
                    borderRadius: 2,
                  }}
                >
                  <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                    Miscellaneous Fee
                  </Typography>
                  <Typography variant="body2" sx={{ fontWeight: 600 }}>
                    {formatCurrency(getNumber(selectedSemester.miscellaneous_fee))}
                  </Typography>
                </Paper>
              </Grid>
              <Grid size={{ xs: 12, sm: 4 }}>
                <Paper
                  sx={{
                    p: 2,
                    bgcolor: (theme) => alpha(theme.palette.info.main, 0.04),
                    borderRadius: 2,
                  }}
                >
                  <Typography variant="caption" sx={{ color: 'text.secondary' }}>
                    Other Fees
                  </Typography>
                  <Typography variant="body2" sx={{ fontWeight: 600 }}>
                    {formatCurrency(getNumber(selectedSemester.other_fees))}
                  </Typography>
                </Paper>
              </Grid>
            </Grid>

            <Typography variant="subtitle2" sx={{ fontWeight: 600, mb: 1.5 }}>
              Subjects ({selectedSemester.subjects?.length || 0})
            </Typography>

            {selectedSemester.subjects?.length === 0 ? (
              <Paper
                elevation={0}
                sx={{
                  border: '1px dashed',
                  borderColor: (theme) => theme.palette.warning.main,
                  borderRadius: 2,
                  p: 4,
                  textAlign: 'center',
                  bgcolor: (theme) => alpha(theme.palette.warning.main, 0.04),
                }}
              >
                <Stack spacing={1.5} alignItems="center">
                  <Box
                    sx={{
                      width: 56,
                      height: 56,
                      borderRadius: '50%',
                      bgcolor: (theme) => alpha(theme.palette.warning.main, 0.1),
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'center',
                    }}
                  >
                    <Iconify
                      icon={'eva:info-outline' as any}
                      width={32}
                      sx={{ color: 'warning.main' }}
                    />
                  </Box>
                  <Typography variant="h6" sx={{ fontWeight: 600, color: 'text.primary' }}>
                    Subjects Not Available Yet
                  </Typography>
                  <Typography variant="body2" sx={{ color: 'text.secondary', maxWidth: 400 }}>
                    The subjects for {selectedSemester.name} {selectedSemester.school_year} have not
                    been added yet. Please check back later or contact the registrar`s office for
                    more information.
                  </Typography>
                  <Chip
                    label="Coming Soon"
                    color="warning"
                    size="small"
                    sx={{ fontWeight: 500, mt: 0.5 }}
                  />
                </Stack>
              </Paper>
            ) : (
              <Paper
                elevation={0}
                sx={{
                  border: '1px solid',
                  borderColor: 'divider',
                  borderRadius: 2,
                  overflow: 'hidden',
                  mb: 2,
                }}
              >
                <TableContainer>
                  <Table size="small">
                    <TableHead>
                      <TableRow
                        sx={{ bgcolor: (theme) => alpha(theme.palette.primary.main, 0.04) }}
                      >
                        <TableCell sx={{ fontWeight: 600 }}>Code</TableCell>
                        <TableCell sx={{ fontWeight: 600 }}>Subject</TableCell>
                        <TableCell sx={{ fontWeight: 600, textAlign: 'center' }}>Units</TableCell>
                        <TableCell sx={{ fontWeight: 600, textAlign: 'center' }}>Grade</TableCell>
                        <TableCell sx={{ fontWeight: 600, textAlign: 'center' }}>Status</TableCell>
                      </TableRow>
                    </TableHead>
                    <TableBody>
                      {selectedSemester.subjects?.map((subject: any) => (
                        <TableRow key={subject.id} hover>
                          <TableCell>
                            <Typography
                              variant="caption"
                              sx={{ fontFamily: 'monospace', fontWeight: 600 }}
                            >
                              {subject.code}
                            </Typography>
                          </TableCell>
                          <TableCell>{subject.name}</TableCell>
                          <TableCell align="center">{subject.units}</TableCell>
                          <TableCell align="center">
                            {subject.grade ? (
                              <Chip
                                label={subject.grade}
                                size="small"
                                color="primary"
                                sx={{ fontWeight: 600 }}
                              />
                            ) : (
                              '-'
                            )}
                          </TableCell>
                          <TableCell align="center">
                            <Chip
                              label={getStatusLabel(subject.status)}
                              color={getStatusColor(subject.status)}
                              size="small"
                              sx={{ fontWeight: 500 }}
                            />
                          </TableCell>
                        </TableRow>
                      ))}
                    </TableBody>
                  </Table>
                </TableContainer>
              </Paper>
            )}
          </>
        )}
      </ModalDialogContent>
    </Box>
  );
}
