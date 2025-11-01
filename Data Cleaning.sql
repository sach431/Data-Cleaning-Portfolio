--cleaning data sql

select *
from PortfolioProject.dbo.NashvilleHousing

--standrad date Format

select SaleDateConverted, CONVERT(Date, SaleDate)
from PortfolioProject.dbo.NashvilleHousing



USE PortfolioProject;
GO

UPDATE dbo.NashvilleHousing
SET SaleDate = CONVERT(date, SaleDate);


ALTER TABLE dbo.NashvilleHousing
ADD SaleDateConverted DATE;

UPDATE dbo.NashvilleHousing
SET SaleDateConverted = CONVERT(date, SaleDate);

--Property Address Data

select *
from PortfolioProject.dbo.NashvilleHousing
--where PropertyAddress is null
order by ParcelID

select a.parcelID, a.PropertyAddress, b.ParcelID, b.PropertyAddress, ISNULL(a.propertyAddress,b.PropertyAddress)
from PortfolioProject.dbo.NashvilleHousing a
join PortfolioProject.dbo.NashvilleHousing b
	on a.ParcelID = b.ParcelID
	And a.[UniqueID ] <> b.[UniqueID ]
Where a.PropertyAddress is null

Update a
SET PropertyAddress = ISNULL(a.propertyAddress,b.PropertyAddress)
from PortfolioProject.dbo.NashvilleHousing a
join PortfolioProject.dbo.NashvilleHousing b
	on a.ParcelID = b.ParcelID
	And a.[UniqueID ] <> b.[UniqueID ]
Where a.PropertyAddress is null


--Individual Columns (Address, City, States)
select PropertyAddress
from PortfolioProject.dbo.NashvilleHousing
--where PropertyAddress is null
--order by ParcelID

SELECT
SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) -1) as Address
,SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) +1, LEN(PropertyAddress)) as Address
from PortfolioProject.dbo.NashvilleHousing


ALTER TABLE dbo.NashvilleHousing
ADD PropertySplitAddress Nvarchar(255);

UPDATE dbo.NashvilleHousing
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) -1)

ALTER TABLE dbo.NashvilleHousing
ADD PropertySplitCity Nvarchar(255);

UPDATE dbo.NashvilleHousing
SET PropertySplitCity = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) +1, LEN(PropertyAddress))

select *
from PortfolioProject.dbo.NashvilleHousing

select OwnerAddress
from PortfolioProject.dbo.NashvilleHousing

select
PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3)
, PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2)
, PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1)
from PortfolioProject.dbo.NashvilleHousing

USE PortfolioProject;
GO

-- Add only if it doesn't exist
IF COL_LENGTH('dbo.NashvilleHousing', 'OwnerSplitAddress') IS NULL
BEGIN
    ALTER TABLE dbo.NashvilleHousing
    ADD OwnerSplitAddress NVARCHAR(255);
END

-- Add City split column if missing
IF COL_LENGTH('dbo.NashvilleHousing', 'OwnerSplitCity') IS NULL
BEGIN
    ALTER TABLE dbo.NashvilleHousing
    ADD OwnerSplitCity NVARCHAR(255);
END

-- Add City split column if missing
IF COL_LENGTH('dbo.NashvilleHousing', 'OwnerSplitState') IS NULL
BEGIN
    ALTER TABLE dbo.NashvilleHousing
    ADD OwnerSplitState NVARCHAR(255);
END

UPDATE dbo.NashvilleHousing
SET OwnerSplitAddress = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3),
    OwnerSplitCity = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2),
    OwnerSplitState= PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1);


select *
from PortfolioProject.dbo.NashvilleHousing

--select Y and N Sold and Vacant

Select Distinct(SoldAsVacant), Count(SoldAsVacant)
from PortfolioProject.dbo.NashvilleHousing
Group by SoldAsVacant
order by 2

Select SoldAsVacant,
    CASE When SoldAsVacant = 'Y' then 'Yes'
         When SoldAsVacant = 'N' then 'No'
         ELSE SoldAsVacant
         END
from PortfolioProject.dbo.NashvilleHousing

USE PortfolioProject;
GO

-- Check table exists
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'NashvilleHousing';
GO

-- Update only if exists
UPDATE dbo.NashvilleHousing
SET SoldAsVacant = CASE
    WHEN SoldAsVacant = 'Y' THEN 'Yes'
    WHEN SoldAsVacant = 'N' THEN 'No'
    ELSE SoldAsVacant
END;


-- Remove Duplicates
WITH RowNumCTE As(
select *,
      ROW_NUMBER() OVER(
      PARTITION BY ParcelID,
                   PropertyAddress,
                   SalePrice,
                   SaleDate,
                   LegalReference
                   ORDER BY
                    UniqueID
                    ) row_num
from PortfolioProject.dbo.NashvilleHousing
--Order by ParcelID
)
Select * 
from RowNumCTE 
Where row_num > 1
Order by PropertyAddress




select *
from PortfolioProject.dbo.NashvilleHousing 

--Delete Unused columns

select *
from PortfolioProject.dbo.NashvilleHousing 

ALTER TABLE PortfolioProject.dbo.NashvilleHousing
DROP COLUMN OwnerAddress, TaxDistrict, PropertyAddress