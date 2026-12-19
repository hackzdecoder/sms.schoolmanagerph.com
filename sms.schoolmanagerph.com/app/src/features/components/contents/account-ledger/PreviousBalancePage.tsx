import React, { useMemo } from 'react';
import { useSelector } from 'react-redux';
import {
  Alert,
  Box,
  Breadcrumbs,
  Button,
  Chip,
  Link,
  Paper,
  Stack,
  Table,
  TableBody,
  TableCell,
  TableContainer,
  TableHead,
  TableRow,
  Typography,
} from '@mui/material';
import { alpha } from '@mui/material/styles';
import { Iconify } from 'src/components/iconify';

interface PreviousBalancePageProps {
  onBack: () => void;
}

export default function PreviousBalancePage({ onBack }: PreviousBalancePageProps) {
  // ============================================================
  //  REDUX STATE
  // ============================================================

  const semestersState = useSelector((state: any) => state.accountLedger.semesters);
  const accountDetailsState = useSelector((state: any) => state.accountLedger.accountDetails);
  const isLoading = semestersState?.isLoading || false;

  // ============================================================
  //  COMPUTED VALUES
  // ============================================================

  const accountDetails = useMemo(
    () => accountDetailsState?.values?.data || null,
    [accountDetailsState?.values?.data],
  );

  const currentSchoolYear = useMemo(() => {
    const now = new Date();
    const year = now.getFullYear();
    const month = now.getMonth() + 1;

    if (month >= 6) {
      return `${year}-${year + 1}`;
    }
    return `${year - 1}-${year}`;
  }, []);

  const semestersData = useMemo(
    () => semestersState?.values?.data || [],
    [semestersState?.values?.data],
  );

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
  //  PREVIOUS RECORDS
  // ============================================================

  const previousRecords = useMemo(() => {
    const records: any[] = [];

    semestersData.forEach((sem: any) => {
      const balance = getNumber(sem.balance);
      const isPreviousYear = sem.school_year !== currentSchoolYear;
      const hasBalance = balance > 0;
      // Include all statuses except 'paid'
      const isNotPaid = sem.status?.toLowerCase() !== 'paid';

      // Show if: previous year + has balance + not paid
      if (isPreviousYear && hasBalance && isNotPaid) {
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

    records.sort((a, b) => b.school_year.localeCompare(a.school_year));

    return records;
  }, [semestersData, currentSchoolYear]);

  const totalBalance = useMemo(() => previousRecords.reduce((sum, record) => sum + record.account_balance, 0), [previousRecords]);

  // ============================================================
  //  LOADING STATE
  // ============================================================

  if (isLoading) {
    return (
      <Box>
        <Box
          sx={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: 400 }}
        >
          <Box sx={{ textAlign: 'center' }}>
            <Iconify
              icon={'svg-spinners:8-dots-rotate' as any}
              width={48}
              sx={{ animation: 'spin 1s linear infinite' }}
            />
            <Typography sx={{ mt: 2 }}>Loading previous balance data...</Typography>
          </Box>
        </Box>
      </Box>
    );
  }

  // ============================================================
  //  RENDER
  // ============================================================

  return (
    <Box>
      {/* Breadcrumbs */}
      <Breadcrumbs
        aria-label="breadcrumb"
        separator={
          <Iconify
            icon={'eva:chevron-right-fill' as any}
            width={14}
            sx={{ color: 'text.secondary', mx: 0.5 }}
          />
        }
        sx={{ fontSize: 13, mb: 3, '& a': { color: 'text.secondary' } }}
      >
        <Link
          underline="hover"
          sx={{ display: 'flex', alignItems: 'center', fontWeight: 500, cursor: 'pointer' }}
          onClick={onBack}
        >
          <Iconify icon={'eva:arrow-back-outline' as any} width={16} sx={{ mr: 0.5 }} />
          Back to Account Summary
        </Link>

        <Typography color="text.primary" sx={{ fontWeight: 600 }}>
          Previous Account Balance
        </Typography>
      </Breadcrumbs>

      {/* Header */}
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
          direction={{ xs: 'column', md: 'row' }}
          justifyContent="space-between"
          alignItems={{ xs: 'flex-start', md: 'center' }}
          spacing={2}
        >
          <Box>
            <Stack direction="row" alignItems="center" spacing={1}>
              <Iconify
                icon={'eva:clock-outline' as any}
                width={24}
                sx={{ color: 'primary.main' }}
              />
              <Typography variant="h5" sx={{ fontWeight: 700 }}>
                Previous Account Balance
              </Typography>
            </Stack>
            <Typography variant="body2" sx={{ color: 'text.secondary', mt: 0.5 }}>
              This is the Unpaid Account Balance for the Previous School Years.
            </Typography>
            {accountDetails && (
              <Typography
                variant="caption"
                sx={{ color: 'text.secondary', display: 'block', mt: 1 }}
              >
                Student: {accountDetails.name} ({accountDetails.studentId})
              </Typography>
            )}
          </Box>
          <Box sx={{ textAlign: { xs: 'left', md: 'right' } }}>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              Total Previous Balance
            </Typography>
            <Typography variant="h4" sx={{ fontWeight: 700, color: 'error.main' }}>
              {formatCurrency(totalBalance)}
            </Typography>
            <Typography variant="caption" sx={{ color: 'text.secondary' }}>
              {previousRecords.length} record(s)
            </Typography>
          </Box>
        </Stack>
      </Paper>

      {/* Info Alert */}
      {previousRecords.length > 0 ? (
        <Alert
          severity="info"
          icon={<Iconify icon={'eva:info-outline' as any} />}
          sx={{ mb: 3, borderRadius: 2 }}
        >
          <Typography variant="body2">
            Showing {previousRecords.length} previous school year record(s) with{' '}
            <strong>unpaid</strong> balance.
          </Typography>
        </Alert>
      ) : (
        <Alert
          severity="success"
          icon={<Iconify icon={'eva:checkmark-circle-2-outline' as any} />}
          sx={{ mb: 3, borderRadius: 2 }}
        >
          <Typography variant="body2">
            ✅ No unpaid previous balance records found. All previous school year balances are fully
            paid.
          </Typography>
        </Alert>
      )}

      {/* Records Table */}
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
                <TableCell sx={{ fontWeight: 600 }}>School Year</TableCell>
                <TableCell sx={{ fontWeight: 600 }}>Enrollment Number</TableCell>
                <TableCell sx={{ fontWeight: 600 }}>Level</TableCell>
                <TableCell sx={{ fontWeight: 600 }}>Section</TableCell>
                <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>Total Amount</TableCell>
                <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>Amount Paid</TableCell>
                <TableCell sx={{ fontWeight: 600, textAlign: 'right' }}>
                  Remaining Balance
                </TableCell>
                <TableCell sx={{ fontWeight: 600 }}>Status</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {previousRecords.length === 0 ? (
                <TableRow>
                  <TableCell colSpan={8} align="center" sx={{ py: 8 }}>
                    <Box sx={{ display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
                      <Iconify
                        icon={'eva:checkmark-circle-2-outline' as any}
                        width={48}
                        sx={{ color: 'success.main', mb: 2 }}
                      />
                      <Typography variant="body2" color="text.secondary">
                        No unpaid previous balance records
                      </Typography>
                      <Typography variant="caption" color="text.secondary">
                        All previous school year balances are fully paid.
                      </Typography>
                    </Box>
                  </TableCell>
                </TableRow>
              ) : (
                previousRecords.map((record, index) => (
                  <TableRow key={index} hover>
                    <TableCell>
                      <Typography variant="body2" sx={{ fontWeight: 500 }}>
                        {record.school_year}
                      </Typography>
                    </TableCell>
                    <TableCell>
                      <Typography variant="caption" sx={{ fontFamily: 'monospace' }}>
                        {record.enrollment_number}
                      </Typography>
                    </TableCell>
                    <TableCell>{record.level}</TableCell>
                    <TableCell>{record.section_course}</TableCell>
                    <TableCell align="right">{formatCurrency(record.original_amount)}</TableCell>
                    <TableCell align="right" sx={{ color: 'success.main' }}>
                      {formatCurrency(record.paid_amount)}
                    </TableCell>
                    <TableCell align="right" sx={{ fontWeight: 700, color: 'error.main' }}>
                      {formatCurrency(record.account_balance)}
                    </TableCell>
                    <TableCell>
                      <Chip
                        label={getStatusLabel(record.status)}
                        color={getStatusColor(record.status)}
                        size="small"
                        sx={{ fontWeight: 500 }}
                      />
                    </TableCell>
                  </TableRow>
                ))
              )}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>

      {/* Summary Footer */}
      {previousRecords.length > 0 && (
        <Paper
          elevation={0}
          sx={{
            p: 2,
            mt: 2,
            borderRadius: 2,
            border: '1px solid',
            borderColor: 'divider',
            bgcolor: (theme) => alpha(theme.palette.grey[100], 0.5),
          }}
        >
          <Stack
            direction={{ xs: 'column', sm: 'row' }}
            justifyContent="space-between"
            alignItems="center"
            spacing={1}
          >
            <Typography variant="body2" sx={{ color: 'text.secondary' }}>
              Total Records: <strong>{previousRecords.length}</strong>
            </Typography>
            <Typography variant="body2" sx={{ color: 'text.secondary' }}>
              Total Unpaid Balance:{' '}
              <strong style={{ color: '#d32f2f' }}>{formatCurrency(totalBalance)}</strong>
            </Typography>
          </Stack>
        </Paper>
      )}

      {/* Back Button */}
      <Box sx={{ mt: 3, display: 'flex', justifyContent: 'flex-end' }}>
        <Button
          variant="contained"
          onClick={onBack}
          startIcon={<Iconify icon={'eva:arrow-back-outline' as any} width={18} />}
          sx={{ borderRadius: 1.5, textTransform: 'none' }}
        >
          Back to Account Summary
        </Button>
      </Box>
    </Box>
  );
}
