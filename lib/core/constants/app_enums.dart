enum WageType {
  daily,
  hourly,
  monthly,
}

enum AttendanceType {
  fullTime,
  halfDay,
  freelance,
  field,
  vacation,
  sick,
  absent,
}

enum TransactionType {
  salary,
  advance,
  bonus,
  transport,
  deduction,
  custom,
}

enum RecordStatus {
  active,
  archived,
}

enum AttachmentParentType {
  workDay,
  transaction,
}

enum AttachmentFileType {
  image,
  pdf,
}

enum AuditAction {
  create,
  update,
  delete,
  archive,
  restore,
}
