# Azure Cost Management Strategy

## Objectives

- Monitor Azure resource consumption.
- Prevent unexpected cloud expenses.
- Optimize infrastructure operating costs.
- Maintain a cost-efficient learning environment.

## Budget Configuration

| Setting        | Value                     |
| -------------- | ------------------------- |
| Scope          | Subscription              |
| Budget name    | budget-hybrid-lab-monthly |
| Monthly budget | 20 CAD                    |
| Reset period   | Monthly                   |

## Alert Thresholds

| Alert type      | Threshold |
| --------------- | --------- |
| Actual cost     | 50%       |
| Actual cost     | 80%       |
| Actual cost     | 100%      |
| Forecasted cost | 100%      |

## Cost Optimization Rules

- Estimate costs before deploying resources.
- Use free-tier services where applicable.
- Select appropriately sized virtual machines.
- Deallocate unused virtual machines.
- Remove unused disks and public IP addresses.
- Delete temporary resources after validation.
- Monitor storage and network consumption.
- Review costs after each lab.

## Important Considerations

- Azure budgets do not automatically stop resources.
- Cost reporting and alerts may be delayed.
- Deallocated virtual machines may still incur disk costs.
- Promotional Azure credits have an expiration date.

## References

- https://learn.microsoft.com/azure/cost-management-billing/
- https://azure.microsoft.com/pricing/calculator/
