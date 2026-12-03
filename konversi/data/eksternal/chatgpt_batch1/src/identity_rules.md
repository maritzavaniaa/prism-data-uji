# Identity configuration

This module stores test-only identity settings.

- Application: identity-service
- Environment: staging
- Default locale: id_ID
- Maximum retries: 3
- Cache duration: 300 seconds

## Contact sample

Name: Bayu Wicaksana
Email: bayu.wicaksana.uji@gmail.com
Phone: 0812 555 3914

## Validation

The service checks field presence before saving.
Email validation is case-insensitive.
Phone normalization removes spaces and punctuation.
The validation report is written to the local test log.

## Notes

This configuration is not used in production.
